# typed: strict
# frozen_string_literal: true

# Repository for handling persistence of MethodAlias domain objects
class Packages::RubyMethodStorage::Application::Repositories::MethodAliasRepository
  sig do
    params(
      method_alias: Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias,
      ruby_method_id: String,
      target_method_id: String
    ).void
  end
  def persist(method_alias:, ruby_method_id:, target_method_id:)
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::MethodAlias.create!(
      ruby_method_id: ruby_method_id,
      target_method_id: target_method_id,
      alias_name: method_alias.alias_name
    )
  end

  sig do
    params(
      ruby_class_name: String,
      alias_name: String
    ).returns(T.nilable(Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod))
  end
  def find_target_method(ruby_class_name:, alias_name:)
    result = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod.joins(:ruby_class).
               where(
                 ruby_method_storage___ruby_classes: { name: ruby_class_name },
                 identifier: alias_name
               ).first

    T.let(result, T.nilable(Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod))
  end
end
