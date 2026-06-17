# typed: strict
# frozen_string_literal: true

# Domain Model for Call Examples
# This model represents a Ruby Method Call Example in the domain layer.
class Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias
  MethodAliasData = T.type_alias { Packages::RubyMethodStorage::Domain::Types::Interfaces::MethodAliasData }

  sig { returns String }
  attr_reader :alias_name

  sig { returns T.nilable(String) }
  attr_reader :ruby_method_id

  sig { returns T.nilable(String) }
  attr_reader :target_method_id

  sig { params(method_alias_data: MethodAliasData).void }
  def initialize(method_alias_data:)
    @alias_name = T.let(method_alias_data.alias_name, String)
    @ruby_method_id = T.let(method_alias_data.ruby_method_id, T.nilable(String))
    @target_method_id = T.let(method_alias_data.target_method_id, T.nilable(String))
  end
end
