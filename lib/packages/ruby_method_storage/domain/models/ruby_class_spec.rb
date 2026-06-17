# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Domain::Models::RubyClass do
  describe '#to_public_data_model' do
    subject(:ruby_class) do
      Packages::RubyMethodStorage::Domain::TestingApi::RubyClassFactory.create_unpersisted_ruby_class
    end

    it 'returns a RubyClassDataStruct with correct name' do
      data_model = ruby_class.to_public_data_model
      expect(data_model.name).to eq(ruby_class.name)
    end

    it 'returns a RubyClassDataStruct with correct ruby_class_type' do
      data_model = ruby_class.to_public_data_model
      expect(data_model.ruby_class_type).to eq(ruby_class.ruby_class_type)
    end

    it 'returns a RubyClassDataStruct with correct url' do
      data_model = ruby_class.to_public_data_model
      expect(data_model.url).to eq(ruby_class.url)
    end
  end
end
