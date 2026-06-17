# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample do
  subject(:call_example) do
    Packages::RubyMethodStorage::Domain::TestingApi::CallExampleFactory.new.create_unpersisted_call_example
  end

  describe '#initialize' do
    it 'sets example_text correctly' do
      expect(call_example.example_text).to eq('Example Text')
    end

    it 'sets ruby_method_id correctly' do
      expect(call_example.ruby_method_id).to be_a(String)
    end

    it 'starts with nil id' do
      expect(call_example.id).to be_nil
    end
  end
end
