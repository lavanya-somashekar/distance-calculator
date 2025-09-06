require 'rails_helper'
require_relative '../../app/services/customer_filter_service'

describe CustomerFilterService do
  let(:customers) do
    [
  { 'name' => 'Alice', 'user_id' => 1, 'latitude' => '19.0590317', 'longitude' => '72.7553452' }, # Mumbai
  { 'name' => 'Bob', 'user_id' => 2, 'latitude' => '18.5204', 'longitude' => '73.8567' }, # Pune
  { 'name' => 'Charlie', 'user_id' => 3, 'latitude' => '19.2', 'longitude' => '72.8' } # Near Mumbai
    ]
  end

  it 'filters and sorts customers within 100km of Mumbai' do
    result = described_class.new(customers).filter_and_sort
    expect(result).to eq([
      { 'name' => 'Alice', 'user_id' => 1 },
      { 'name' => 'Charlie', 'user_id' => 3 }
    ])
  end
end
