# typed: strict
# frozen_string_literal: true

# Interface for Ruby Class
module Packages::RubyMethodStorage::Domain::Types::Interfaces::MethodAliasData
  extend T::Sig
  extend T::Helpers

  interface!

  sig { abstract.returns(T.nilable(String)) }
  def ruby_method_id; end

  sig { abstract.returns(T.nilable(String)) }
  def target_method_id; end

  sig { abstract.returns(String) }
  def alias_name; end
end
