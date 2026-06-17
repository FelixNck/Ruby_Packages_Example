# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias do
  subject(:method_alias) do
    Packages::RubyMethodStorage::Domain::TestingApi::MethodAliasFactory.new.create_unpersisted_method_alias
  end

  describe '#initialize' do
    it 'sets alias_name correctly' do
      expect(method_alias.alias_name).to eq('sample_alias')
    end

    it 'sets ruby_method_id correctly' do
      expect(method_alias.ruby_method_id).to eq('method_123')
    end

    it 'sets target_method_id correctly' do
      expect(method_alias.target_method_id).to eq('target_456')
    end

    it 'starts with nil id' do
      expect(method_alias.id).to be_nil
    end
  end
end
