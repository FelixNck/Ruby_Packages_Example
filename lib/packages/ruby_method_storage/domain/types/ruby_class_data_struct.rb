# typed: strict
# frozen_string_literal: true

# Data Transfer Object representing a single Ruby Class
class Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct < T::Struct
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyClassData

  const :name, String
  const :ruby_class_type, String
  const :url, String

  sig { void }
  def validate
    raise ArgumentError, "Missing required attribute 'name'" if name.blank?
    raise ArgumentError, "Missing required attribute 'type'" if ruby_class_type.blank?
    raise ArgumentError, "Missing required attribute 'url'" if url.blank?
  end
end
