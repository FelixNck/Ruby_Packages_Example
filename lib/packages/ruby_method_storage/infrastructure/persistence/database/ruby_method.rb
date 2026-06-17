# typed: strict
# frozen_string_literal: true

# Database model for Ruby methods
class Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod <
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::PackageRecord
  belongs_to(
    :ruby_class,
    class_name: 'Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass',
    inverse_of: :ruby_methods
  )

  has_many :call_examples, dependent: :destroy
  has_many(
    :method_aliases,
    dependent: :destroy,
    class_name: 'Packages::RubyMethodStorage::Infrastructure::Persistence::Database::MethodAlias'
  )
  has_many :alias_methods, through: :method_aliases, source: :target_method
end
