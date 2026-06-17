# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct do
  it 'does not raise an error with valid data' do
    struct = described_class.new(
      name: 'Array',
      ruby_class_type: 'class',
      url: 'https://ruby-doc.org/core/Array.html'
    )

    expect { struct.validate }.not_to raise_error
  end

  it 'raises an error when name is blank' do
    struct = described_class.new(
      name: '',
      ruby_class_type: 'class',
      url: 'https://ruby-doc.org/core/Array.html'
    )

    expect { struct.validate }.to raise_error(ArgumentError, "Missing required attribute 'name'")
  end

  it 'raises an error when ruby_class_type is blank' do
    struct = described_class.new(
      name: 'Array',
      ruby_class_type: '',
      url: 'https://ruby-doc.org/core/Array.html'
    )

    expect { struct.validate }.to raise_error(ArgumentError, "Missing required attribute 'type'")
  end

  it 'raises an error when url is blank' do
    struct = described_class.new(
      name: 'Array',
      ruby_class_type: 'class',
      url: ''
    )

    expect { struct.validate }.to raise_error(ArgumentError, "Missing required attribute 'url'")
  end
end
