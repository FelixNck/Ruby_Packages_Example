# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Public::RubyMethodStorage do
  describe '#services' do
    it 'returns services instance' do
      expect(described_class.services).to be_a(Packages::RubyMethodStorage::Application::Services)
    end
  end

  describe '#queries' do
    it 'returns queries instance' do
      expect(described_class.queries).to be_a(Packages::RubyMethodStorage::Application::Queries)
    end
  end

  describe '#testing_api' do
    it 'returns testing_api instance' do
      expect(described_class.testing_api).to be_a(Packages::RubyMethodStorage::Application::TestingApi)
    end
  end
end
