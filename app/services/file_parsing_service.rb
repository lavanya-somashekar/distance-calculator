# frozen_string_literal: true

require 'json'

class FileParsingService
  class ParseError < StandardError; end

  def self.parse(file_param)
    file = file_param.respond_to?(:tempfile) ? file_param.tempfile : file_param
    file.rewind if file.respond_to?(:rewind)
    customers = []
    begin
      file.each_line do |line|
        next if line.strip.empty?
        customers << JSON.parse(line)
      end
    rescue => e
      raise ParseError, e.message
    end
    customers
  end
end
