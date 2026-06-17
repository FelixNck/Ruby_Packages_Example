# typed: strict
# frozen_string_literal: true

# Public Interface for Method Alias
module Packages::RubyMethodStorage::Public::Interfaces::MethodAliasData
  extend T::Sig
  extend T::Helpers

  interface!

  sig { abstract.returns(String) }
  def alias_name; end
end
