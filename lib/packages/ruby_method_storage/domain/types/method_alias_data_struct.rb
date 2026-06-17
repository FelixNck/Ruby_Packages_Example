# typed: strict
# frozen_string_literal: true

# Data Transfer Object representing a single Call Example for a Ruby Method
class Packages::RubyMethodStorage::Domain::Types::MethodAliasDataStruct < T::Struct
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::MethodAliasData

  const :ruby_method_id, T.nilable(String)
  const :target_method_id, T.nilable(String)
  const :alias_name, String
end
