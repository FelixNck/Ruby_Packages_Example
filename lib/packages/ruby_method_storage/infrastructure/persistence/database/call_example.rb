# typed: strict
# frozen_string_literal: true

# Database model for Ruby method call examples
class Packages::RubyMethodStorage::Infrastructure::Persistence::Database::CallExample <
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::PackageRecord
  belongs_to :ruby_method
end
