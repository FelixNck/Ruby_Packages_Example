# typed: strict
# frozen_string_literal: true

# Data Transfer Object representing a single Call Example for a Ruby Method
class Packages::RubyMethodStorage::Domain::Types::CallExampleDataStruct < T::Struct
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::CallExampleData

  const :ruby_method_id, T.nilable(String)
  const :example_text, String
end
