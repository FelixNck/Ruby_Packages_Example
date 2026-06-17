# typed: strict
# frozen_string_literal: true

# Interface for Ruby Class
module Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyMethodData
  extend T::Sig
  extend T::Helpers

  interface!

  sig { abstract.returns(String) }
  def name; end

  sig { abstract.returns(String) }
  def identifier; end

  sig { abstract.returns(String) }
  def ruby_method_type; end

  sig { abstract.returns(String) }
  def url; end

  sig { abstract.returns(T.nilable(String)) }
  def description; end

  sig { abstract.returns(T.nilable(String)) }
  def detail_html; end

  sig { abstract.returns(Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyClassData) }
  def ruby_class_data_struct; end

  sig { abstract.returns(T.nilable(T::Array[Packages::RubyMethodStorage::Domain::Types::Interfaces::CallExampleData])) }
  def call_examples; end

  sig { abstract.returns(T.nilable(T::Array[Packages::RubyMethodStorage::Domain::Types::Interfaces::MethodAliasData])) }
  def aliases; end
end
