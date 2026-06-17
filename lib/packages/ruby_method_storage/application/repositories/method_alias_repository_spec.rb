# typed: strict
# frozen_string_literal: true

# Spec for MethodAliasRepository
RSpec.describe Packages::RubyMethodStorage::Application::Repositories::MethodAliasRepository do
  subject(:repository) { described_class.new }

  let(:ruby_method) do
    Packages::RubyMethodStorage::Application::TestingApi.new.ruby_method_and_class(method_name: 'original_method')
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

  let(:target_ruby_method) do
    Packages::RubyMethodStorage::Application::TestingApi.new.ruby_method_and_class(method_name: 'target_method')
  end

  let(:target_method_id) do
    Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository.
      new.
      find_ruby_method_by_identifier_and_class(
        identifier: target_ruby_method.identifier,
        ruby_class: target_ruby_method.ruby_class_data_struct.name
      ).
      id
  end

  let(:method_alias) do
    Packages::RubyMethodStorage::Domain::TestingApi::MethodAliasFactory.
      new(
        alias_name: 'Array#original_method',
        ruby_method_id: ruby_method_id,
        target_method_id: target_method_id
      ).
      create_unpersisted_method_alias
  end

  describe '#persist' do
    it 'persists a method alias' do
      expect do
        repository.persist(
          method_alias: method_alias,
          ruby_method_id: ruby_method_id,
          target_method_id: target_method_id
        )
      end.to change(
        Packages::RubyMethodStorage::Infrastructure::Persistence::Database::MethodAlias,
        :count
      ).by(1)
    end
  end

  describe '#find_target_method' do
    it 'returns the matching RubyMethod record if found' do
      repository.persist(
        method_alias: method_alias,
        ruby_method_id: ruby_method_id,
        target_method_id: target_method_id
      )

      result = repository.find_target_method(
        ruby_class_name: ruby_method.ruby_class_data_struct.name,
        alias_name: method_alias.alias_name
      )

      expect(result&.name).to eq(ruby_method.name)
    end

    it 'returns nil if no matching method is found' do
      result = repository.find_target_method(
        ruby_class_name: 'NonExistent',
        alias_name: 'DoesNotExist'
      )

      expect(result).to be_nil
    end
  end
end
