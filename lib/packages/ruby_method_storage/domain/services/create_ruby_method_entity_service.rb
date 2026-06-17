# typed: strict
# frozen_string_literal: true

# Service class responsible for creating RubyMethod domain entities.
class Packages::RubyMethodStorage::Domain::Services::CreateRubyMethodEntityService
  private

  sig { returns(Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyMethodData) }
  attr_reader :ruby_method_data

  sig { returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod) }
  attr_reader :ruby_method_entity

  public

  sig do
    params(
      ruby_method_data: Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyMethodData,
      ruby_method_entity: Packages::RubyMethodStorage::Domain::Models::RubyMethod
    ).void
  end
  def initialize(ruby_method_data:, ruby_method_entity:)
    @ruby_method_data = ruby_method_data
    @ruby_method_entity = ruby_method_entity
  end

  sig { returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod) }
  def call
    ruby_method_entity = build_ruby_method_entity
    add_call_examples
    add_method_aliases
    ruby_method_entity
  end

  private

  sig { returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod) }
  def build_ruby_method_entity
    Packages::RubyMethodStorage::Domain::Models::RubyMethod.new(
      ruby_method_data: ruby_method_data
    )
  end

  sig { returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample]) }
  def build_call_example_entities
    call_examples = ruby_method_data.call_examples || []

    call_examples.map.each do |call_example|
      call_example_data = Packages::RubyMethodStorage::Domain::Types::CallExampleDataStruct.new(
        example_text: call_example.example_text,
        ruby_method_id: nil
      )
      Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample.new(call_example_data:)
    end
  end

  sig { returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias]) }
  def build_method_alias_entities
    alias_identifiers = ruby_method_data.aliases || []

    alias_identifiers.map do |method_alias|
      method_alias_data = Packages::RubyMethodStorage::Domain::Types::MethodAliasDataStruct.new(
        alias_name: method_alias.alias_name,
        ruby_method_id: nil,
        target_method_id: nil
      )

      Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias.new(method_alias_data:)
    end
  end

  sig { void }
  def add_call_examples
    call_examples = build_call_example_entities
    call_examples.each do |call_example|
      ruby_method_entity.add_call_example(call_example: call_example)
    end
  end

  sig { void }
  def add_method_aliases
    aliases = build_method_alias_entities
    aliases.each do |method_alias|
      ruby_method_entity.add_alias(method_alias: method_alias)
    end
  end
end
