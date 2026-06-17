# typed: strict
# frozen_string_literal: true

# the base record for all database models in this package
class Packages::RubyMethodStorage::Infrastructure::Persistence::Database::PackageRecord <
    Packages::Core::Public::ApplicationRecord
  extend T::Helpers

  abstract!

  self.abstract_class = true
  self.table_name_prefix = 'ruby_method_storage___'
end
