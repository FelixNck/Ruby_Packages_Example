# typed: strict
# frozen_string_literal: true

# ActiveRecord Database model for Ruby classes
class Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass <
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::PackageRecord
  self.table_name = 'ruby_method_storage___ruby_classes'

  has_many(
    :ruby_methods,
    class_name: 'Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod',
    inverse_of: :ruby_class,
    dependent: :destroy
  )
end
