# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Domain::Models::RubyMethod do
  describe '#set_id' do
    subject(:ruby_method) do
      Packages::RubyMethodStorage::Domain::TestingApi::RubyMethodFactory.new.create_unpersisted_ruby_method
    end

    it 'raises if ID is already set' do
      ruby_method.persist
      expect { ruby_method.set_id(id: '456') }.to raise_error('ID is already set')
    end

    it 'expects the id to be nil' do
      expect(ruby_method.id).to be_nil
    end

    it 'sets the ID' do
      ruby_method.set_id(id: '123')
      expect(ruby_method.id).to eq('123')
    end
  end
end
