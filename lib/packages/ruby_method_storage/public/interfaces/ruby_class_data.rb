# typed: strict
# frozen_string_literal: true

# Public Interface for Ruby Class
module Packages::RubyMethodStorage::Public::Interfaces::RubyClassData
  extend T::Sig
  extend T::Helpers

  interface!

  sig { abstract.returns(String) }
  def name; end

  sig { abstract.returns(String) }
  def ruby_class_type; end

  sig { abstract.returns(String) }
  def url; end
end
