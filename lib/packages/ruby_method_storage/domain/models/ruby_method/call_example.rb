# typed: strict
# frozen_string_literal: true

# Domain Model for Call Examples
# This model represents a Ruby Method Call Example in the domain layer.
class Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample
  CallExampleData = T.type_alias { Packages::RubyMethodStorage::Domain::Types::Interfaces::CallExampleData }

  sig { returns(String) }
  attr_reader :example_text

  sig { returns(String) }
  attr_reader :ruby_method_id

  sig { params(call_example_data: CallExampleData).void }
  def initialize(call_example_data:)
    @ruby_method_id = T.let(call_example_data.ruby_method_id, String)
    @example_text = T.let(call_example_data.example_text, String)
  end
end
