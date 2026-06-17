# typed: strict
# frozen_string_literal: true

# Repository for handling persistence of RubyMethod domain objects.
class Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository

  # Exception raised by the persistence layer when it fails to retrieve a RubyMethod
  class RubyMethodNotFoundError < StandardError; end

  sig do
    params(
      ruby_method: Packages::RubyMethodStorage::Domain::Models::RubyMethod
    ).returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod)
  end
  def persist_ruby_method(ruby_method:)
    record = create_ruby_method_record(ruby_method: ruby_method)
    ruby_method.set_id(id: record.id)

    persist_call_examples(ruby_method:)
    persist_method_aliases(ruby_method:)

    ruby_method
  end

  sig { params(identifier: String, ruby_class: String).returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod) }
  def find_ruby_method_by_identifier_and_class(identifier:, ruby_class:)
    persisted_ruby_class = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass.find_by!(name: ruby_class)
    persisted_ruby_method = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod.find_by!(
      identifier:,
      ruby_class_id: persisted_ruby_class.id
    )
    build_from_persistence(persisted_ruby_method: persisted_ruby_method)
  rescue ActiveRecord::RecordNotFound
    raise RubyMethodNotFoundError, "Ruby method with identifier #{identifier} not found"
  end

  sig { returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod]) }
  def all_ruby_methods
    persisted_ruby_methods = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod.all.to_a
    persisted_ruby_methods.map do |persisted_ruby_method|
      build_from_persistence(persisted_ruby_method:)
    end
  end

  sig do
    params(
      persisted_ruby_method: Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod
    ).returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod)
  end
  def build_from_persistence(persisted_ruby_method:)
    persisted_ruby_class = T.must(persisted_ruby_method.ruby_class)

    ruby_method_data = Packages::RubyMethodStorage::Domain::Types::RubyMethodDataStruct.new(
      name: persisted_ruby_method.name,
      identifier: persisted_ruby_method.identifier,
      ruby_method_type: persisted_ruby_method.ruby_method_type,
      url: persisted_ruby_method.url,
      description: persisted_ruby_method.description,
      detail_html: persisted_ruby_method.detail_html,
      ruby_class_data_struct: Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct.new(
        name: persisted_ruby_class.name,
        ruby_class_type: persisted_ruby_class.ruby_class_type,
        url: persisted_ruby_class.url
      ),
      call_examples:
        persisted_ruby_method.call_examples.map do |persisted_call_example|
          Packages::RubyMethodStorage::Domain::Types::CallExampleDataStruct.new(
            example_text: T.must(persisted_call_example.example_text)
          )
        end,
      aliases:
        persisted_ruby_method.method_aliases.map do |persisted_method_alias|
          Packages::RubyMethodStorage::Domain::Types::MethodAliasDataStruct.new(
            alias_name: persisted_method_alias.alias_name,
            target_method_id: persisted_method_alias.target_method_id,
            ruby_method_id: persisted_method_alias.ruby_method_id
          )
        end
    )
    Packages::RubyMethodStorage::Domain::Models::RubyMethod.new(ruby_method_data: ruby_method_data, id: persisted_ruby_method.id)
  end

  private

  sig do
    params(ruby_method: Packages::RubyMethodStorage::Domain::Models::RubyMethod).
      returns(Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod)
  end
  def create_ruby_method_record(ruby_method:)
    persisted_ruby_class = find_ruby_class_for_method(ruby_method:)
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod.create!(
      name: ruby_method.name,
      identifier: ruby_method.identifier,
      ruby_method_type: ruby_method.ruby_method_type,
      url: ruby_method.url,
      description: ruby_method.description,
      detail_html: ruby_method.detail_html,
      ruby_class: persisted_ruby_class
    )
  end

  sig { params(ruby_method: Packages::RubyMethodStorage::Domain::Models::RubyMethod).returns(Packages::RubyMethodStorage::Domain::Models::RubyClass) }
  def find_ruby_class_for_method(ruby_method:)
    Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository.new.find_ruby_class_by_name(
      name: ruby_method.ruby_class.name
    )
  end

  sig { params(ruby_method: Packages::RubyMethodStorage::Domain::Models::RubyMethod).void }
  def persist_call_examples(ruby_method:)
    ruby_method.call_examples.each do |call_example|
      Packages::RubyMethodStorage::Application::Repositories::CallExampleRepository.new.persist(
        call_example: call_example,
        ruby_method_id: T.must(ruby_method.id)
      )
    end
  end

  sig { params(ruby_method: Packages::RubyMethodStorage::Domain::Models::RubyMethod).void }
  def persist_method_aliases(ruby_method:)
    ruby_method.aliases.each do |method_alias|
      target_method_id = Packages::RubyMethodStorage::Application::Repositories::MethodAliasRepository.new.find_target_method(
        ruby_class_name: ruby_method.ruby_class.name,
        alias_name: method_alias.alias_name
      )&.id

      Packages::RubyMethodStorage::Application::Repositories::MethodAliasRepository.new.persist(
        ruby_method_id: T.must(ruby_method.id),
        target_method_id: T.must(target_method_id),
        method_alias: method_alias
      )
    end
  end
end
