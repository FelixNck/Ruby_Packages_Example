# typed: strict
# frozen_string_literal: true

# Database model for Ruby method aliases
class Packages::RubyMethodStorage::Infrastructure::Persistence::Database::MethodAlias <
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::PackageRecord
  belongs_to :ruby_method
  belongs_to :target_method, class_name: 'Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyMethod'
end
