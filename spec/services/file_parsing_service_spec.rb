require 'rails_helper'
require 'stringio'

describe FileParsingService do
  let(:valid_content) do
    <<~TXT
      {"name": "Alice", "user_id": 1, "latitude": "19.0590317", "longitude": "72.7553452"}
      {"name": "Bob", "user_id": 2, "latitude": "18.5204", "longitude": "73.8567"}
    TXT
  end

  let(:invalid_content) { "not json\n" }

  it 'parses valid file and returns array of customers' do
    file = StringIO.new(valid_content)
    customers = FileParsingService.parse(file)
    expect(customers.size).to eq(2)
    expect(customers.first['name']).to eq('Alice')
    expect(customers.last['user_id']).to eq(2)
  end

  it 'raises ParseError for invalid JSON' do
    file = StringIO.new(invalid_content)
    expect {
      FileParsingService.parse(file)
    }.to raise_error(FileParsingService::ParseError)
  end

  it 'skips blank lines' do
    content = "{\"name\": \"Alice\", \"user_id\": 1, \"latitude\": \"19.0590317\", \"longitude\": \"72.7553452\"}\n\n"
    file = StringIO.new(content)
    customers = FileParsingService.parse(file)
    expect(customers.size).to eq(1)
    expect(customers.first['name']).to eq('Alice')
  end
end
