# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Domain::Types::RubyMethodDataStruct do
  let(:valid_class_data) do
    Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct.new(
      name: 'Array',
      ruby_class_type: 'class',
      url: 'https://ruby-doc.org/core/Array.html'
    )
  end

  it 'does not raise an error with valid data' do
    struct = described_class.new(
      name: 'map',
      identifier: 'Array#map',
      ruby_method_type: 'instance',
      url: 'https://ruby-doc.org/Array#map',
      description: 'maps values',
      detail_html: '<p>maps values</p>',
      ruby_class_data_struct: valid_class_data
    )

    expect { struct.validate }.not_to raise_error
  end

  it 'raises an error when name is blank' do
    struct = described_class.new(
      name: '',
      identifier: 'Array#map',
      ruby_method_type: 'instance',
      url: 'https://ruby-doc.org/Array#map',
      description: nil,
      detail_html: nil,
      ruby_class_data_struct: valid_class_data
    )

    expect { struct.validate }.to raise_error(ArgumentError, "Missing required attribute 'name'")
  end

  it 'raises an error when identifier is blank' do
    struct = described_class.new(
      name: 'map',
      identifier: '',
      ruby_method_type: 'instance',
      url: 'https://ruby-doc.org/Array#map',
      description: nil,
      detail_html: nil,
      ruby_class_data_struct: valid_class_data
    )

    expect { struct.validate }.to raise_error(ArgumentError, "Missing required attribute 'identifier'")
  end

  it 'raises an error when ruby_method_type is blank' do
    struct = described_class.new(
      name: 'map',
      identifier: 'Array#map',
      ruby_method_type: '',
      url: 'https://ruby-doc.org/Array#map',
      description: nil,
      detail_html: nil,
      ruby_class_data_struct: valid_class_data
    )

    expect { struct.validate }.to raise_error(ArgumentError, "Missing required attribute 'ruby_method_type'")
  end

  it 'raises an error when url is blank' do
    struct = described_class.new(
      name: 'map',
      identifier: 'Array#map',
      ruby_method_type: 'instance',
      url: '',
      description: nil,
      detail_html: nil,
      ruby_class_data_struct: valid_class_data
    )

    expect { struct.validate }.to raise_error(ArgumentError, "Missing required attribute 'url'")
  end
end
