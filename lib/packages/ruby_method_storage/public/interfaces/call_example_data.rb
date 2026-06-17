# typed: strict
# frozen_string_literal: true

# Public Interface for Call Example
module Packages::RubyMethodStorage::Public::Interfaces::CallExampleData
  extend T::Sig
  extend T::Helpers

  interface!

  sig { abstract.returns(String) }
  def example_text; end
end
