# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Application::Repositories::CallExampleRepository do
  subject(:repository) { described_class.new }

  let(:testing_api) do
    Packages::RubyMethodStorage::Application::TestingApi.new
  end

  let(:ruby_method) do
    testing_api.ruby_method_and_class
  end

  let(:ruby_method_id) do
    Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository.
      new.
      find_ruby_method_by_identifier_and_class(
        identifier: ruby_method.identifier,
        ruby_class: ruby_method.ruby_class_data_struct.name
      ).
      id
  end

  let(:call_example) do
    Packages::RubyMethodStorage::Domain::TestingApi::CallExampleFactory.
      new(ruby_method_id: ruby_method_id).
      create_unpersisted_call_example
  end

  describe '#persist' do
    it 'persists a call example' do
      expect do
        repository.persist(
          call_example: call_example,
          ruby_method_id: ruby_method_id
        )
      end.to change(
        Packages::RubyMethodStorage::Infrastructure::Persistence::Database::CallExample,
        :count
      ).by(1)
    end
  end
end
