# typed: strict
# frozen_string_literal: true


# Represents the input data structure for a Ruby class within the public API
class Packages::RubyMethodStorage::Public::Data::RubyClassData < T::Struct
  include Packages::RubyMethodStorage::Public::Interfaces::RubyClassData

  const :name, String
  const :ruby_class_type, String
  const :url, String
  prop :ruby_methods, T::Array[Packages::RubyMethodStorage::Public::Data::RubyMethodData], default: []
end
