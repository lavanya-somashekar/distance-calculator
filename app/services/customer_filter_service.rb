# frozen_string_literal: true

require_relative '../lib/distance_calculator'

class CustomerFilterService
  MUMBAI_LAT = DistanceCalculator::MUMBAI_LAT
  MUMBAI_LON = DistanceCalculator::MUMBAI_LON
  MAX_DISTANCE_KM = 100.0

  def initialize(customers)
    @customers = customers
  end

  def filter_and_sort
    filtered = @customers.select do |customer|
      lat = customer['latitude'].to_f
      lon = customer['longitude'].to_f
      DistanceCalculator.haversine_distance(lat, lon, MUMBAI_LAT, MUMBAI_LON) <= MAX_DISTANCE_KM
    end
    filtered.sort_by { |c| c['user_id'].to_i }.map { |c| { 'name' => c['name'], 'user_id' => c['user_id'] } }
  end
end
