# typed: strict
# frozen_string_literal: true

# Interface for Ruby Class
module Packages::RubyMethodStorage::Domain::Types::Interfaces::CallExampleData
  extend T::Sig
  extend T::Helpers

  interface!

  sig { abstract.returns(String) }
  def ruby_method_id; end

  sig { abstract.returns(String) }
  def example_text; end
end
