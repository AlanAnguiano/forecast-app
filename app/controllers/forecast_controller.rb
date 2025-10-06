class ForecastController < ApplicationController
  def index
    return unless params[:q].present?
    units = params[:units] == "imperial" ? "imperial" : "metric"

    forecast_service = Openweather::Forecast.new
    @forecast = forecast_service.for_address_or_zip(params[:q], units: units)
  rescue Openweather::Error => e
    flash.now[:alert] = e.message
  rescue => e
    flash.now[:alert] = "An unexpected error occurred: #{e.message}"
  end
end
