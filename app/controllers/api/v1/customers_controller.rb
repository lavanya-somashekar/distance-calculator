
class Api::V1::CustomersController < ApplicationController
  require 'json'

  # POST /api/v1/customers/upload
  def upload
    if params[:file].blank?
      render json: { error: 'No file uploaded' }, status: :bad_request and return
    end

    begin
      customers = FileParsingService.parse(params[:file])
      filtered_customers = CustomerFilterService.new(customers).filter_and_sort
      render json: { customers: filtered_customers }, status: :ok
    rescue FileParsingService::ParseError => e
      render json: { error: 'Invalid file format', details: e.message }, status: :unprocessable_entity
    end
  end
end
