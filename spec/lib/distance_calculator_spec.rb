require 'rails_helper'
require_relative '../../app/lib/distance_calculator'

describe DistanceCalculator do
  it 'calculates the correct distance between two points' do
    # Mumbai office to itself should be 0
  d = described_class.haversine_distance('19.0590317'.to_f, '72.7553452'.to_f, '19.0590317'.to_f, '72.7553452'.to_f)
  expect(d).to be_within(0.001).of(0)

  # Mumbai office to a point ~100km away (approximate)
  d2 = described_class.haversine_distance('19.0590317'.to_f, '72.7553452'.to_f, '18.5204'.to_f, '73.8567'.to_f) # Pune
  expect(d2).to be_within(2).of(130.5) # Mumbai-Pune is ~130.5km by Haversine
  end
end
