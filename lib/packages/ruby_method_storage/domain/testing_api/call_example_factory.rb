# typed: strict
# frozen_string_literal: true

# Factory for creating and persisting CallExample domain objects in the testing environment
class Packages::RubyMethodStorage::Domain::TestingApi::CallExampleFactory
  private

  sig { returns(String) }
  attr_reader :ruby_method_id

  public

  sig do
    params(ruby_method_id: String).void
  end
  def initialize(ruby_method_id: '123abc')
    @ruby_method_id = ruby_method_id
  end

  sig { returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample) }
  def create_unpersisted_call_example
    Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample.new(
      call_example_data: Packages::RubyMethodStorage::Domain::Types::CallExampleDataStruct.new(
        ruby_method_id: ruby_method_id,
        example_text: 'Example Text'
      )
    )
  end
end
