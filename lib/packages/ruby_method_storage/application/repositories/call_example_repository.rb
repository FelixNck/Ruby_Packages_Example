# typed: strict
# frozen_string_literal: true

# Repository for handling persistence of CalLExample domain objects
class Packages::RubyMethodStorage::Application::Repositories::CallExampleRepository
  sig do
    params(
      call_example: Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample,
      ruby_method_id: String
    ).void
  end
  def persist(call_example:, ruby_method_id:)
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::CallExample.create!(
      ruby_method_id: ruby_method_id,
      example_text: call_example.example_text
    )
  end
end
