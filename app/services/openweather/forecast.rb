module Openweather
  class Forecast
    def initialize
      @client = Openweather::Client.new
    end

    def for_address_or_zip(input, country: "US", units: "metric")
      coords = resolve_coordinates(input, country:)
      cache_key = "forecast:#{ coords[:lat] }:#{ coords[:lon] }:#{ units }"

      from_cache = Rails.cache.exist?(cache_key)
      data = Rails.cache.fetch(cache_key, expires_in: 30.minutes) do
        @client.one_call(lat: coords[:lat], lon: coords[:lon], exclude: "minutely,hourly,alerts", units: units)
      end

      build_result(coords, data, from_cache)
    end

    private

    def resolve_coordinates(input, country:)
      query = input.to_s.strip
      if zip?(query)
        res = @client.geocode_zip(zip: query, country:)
        raise Openweather::Error, "ZIP code '#{query}' not found" unless res.code == 200
        body = res.parsed_response
        { lat: body["lat"], lon: body["lon"], name: body["name"] || "#{query}, #{country}" }
      else
        res = @client.geocode_direct(q: query, limit: 1)
        raise Openweather::Error, "Address '#{query}' not found" unless res.code == 200 && res.parsed_response.any?
        data = res.parsed_response.first
        { lat: data["lat"], lon: data["lon"], name: [ data["name"], data["state"], data["country"] ].compact.join(", ") }
      end
    end

    def zip?(query)
      query.match?(/\A\d{4,6}\z/)
    end

    def build_result(coords, data, from_cache)
      daily = data.fetch("daily")
      {
        location: coords[:name],
        current_temp: data.dig("current", "temp"),
        high: daily.first.dig("temp", "max"),
        low: daily.first.dig("temp", "min"),
        description: data.dig("current", "weather", 0, "description"),
        daily: daily.map { |d| normalize_day(d) },
        from_cache: from_cache
      }
    end

    def normalize_day(day)
      {
        date: Time.at(day["dt"]).to_date,
        min: day.dig("temp", "min"),
        max: day.dig("temp", "max"),
        desc: day.dig("weather", 0, "description"),
        icon: day.dig("weather", 0, "icon")
      }
    end
  end
end
