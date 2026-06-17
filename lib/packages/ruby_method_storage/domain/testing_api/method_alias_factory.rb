# typed: strict
# frozen_string_literal: true

# Factory for creating and persisting MethodAlias domain objects in the testing environment
class Packages::RubyMethodStorage::Domain::TestingApi::MethodAliasFactory
  private

  sig { returns(String) }
  attr_reader :alias_name

  sig { returns(String) }
  attr_reader :ruby_method_id

  sig { returns(String) }
  attr_reader :target_method_id

  public

  sig do
    params(alias_name: String, ruby_method_id: String, target_method_id: String).void
  end
  def initialize(alias_name: 'Array#map', ruby_method_id: '123abc', target_method_id: '456def')
    @alias_name = alias_name
    @ruby_method_id = ruby_method_id
    @target_method_id = target_method_id
  end

  sig { returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias) }
  def create_unpersisted_method_alias
    Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias.new(
      method_alias_data: Packages::RubyMethodStorage::Domain::Types::MethodAliasDataStruct.new(
        alias_name: alias_name,
        ruby_method_id: ruby_method_id,
        target_method_id: target_method_id
      )
    )
  end
end
