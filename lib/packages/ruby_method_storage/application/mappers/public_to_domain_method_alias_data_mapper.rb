# typed: strict
# frozen_string_literal: true

# Adapter to map Public RubyMethodData to Domain RubyMethodData interface
class Packages::RubyMethodStorage::Application::Mappers::PublicToDomainMethodAliasDataMapper
  extend T::Sig
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::MethodAliasData

  sig { params(public_data: Packages::RubyMethodStorage::Public::Interfaces::MethodAliasData).void }
  def initialize(public_data)
    @public_data = T.let(public_data, Packages::RubyMethodStorage::Public::Interfaces::MethodAliasData)
  end

  sig { override.returns(String) }
  def alias_name
    @public_data.alias_name
  end

  sig { override.returns(T.nilable(String)) }
  def ruby_method_id; end

  sig { override.returns(T.nilable(String)) }
  def target_method_id; end
end
