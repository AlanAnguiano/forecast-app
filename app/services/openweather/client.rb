module Openweather
  class Error < StandardError; end

  class Client
    include HTTParty

    base_uri "https://api.openweathermap.org"

    def initialize
      @api_key = Rails.application.credentials.dig(:openweather, :api_key)
    end

    def one_call(lat:, lon:, exclude: nil, units:)
      query = { lat:, lon:, appid: @api_key, units: }
      query[:exclude] = exclude if exclude

      response = self.class.get("/data/3.0/onecall", query:)
      handle_response(response)
    end

    def geocode_direct(q:, limit: 1)
      response = self.class.get("/geo/1.0/direct", query: { q:, limit:, appid: @api_key })
      handle_response(response)
    end

    def geocode_zip(zip:, country: "US")
      response = self.class.get("/geo/1.0/zip", query: { zip: "#{zip},#{country}", appid: @api_key })
      handle_response(response)
    end

    private

    def handle_response(response)
      unless response.success?
        raise Openweather::Error, "OpenWeather API error: #{response.code} #{response.body}"
      end

      response
    end
  end
end
