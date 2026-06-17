# typed: strict
# frozen_string_literal: true

# Data Transfer Object representing a Ruby Method
class Packages::RubyMethodStorage::Domain::Types::RubyMethodDataStruct < T::Struct
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyMethodData

  const :name, String
  const :identifier, String
  const :ruby_method_type, String
  const :url, String
  const :description, T.nilable(String)
  const :detail_html, T.nilable(String)
  const :ruby_class_data_struct, Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyClassData
  const :call_examples, T.nilable(T::Array[Packages::RubyMethodStorage::Domain::Types::Interfaces::CallExampleData])
  const :aliases, T.nilable(T::Array[Packages::RubyMethodStorage::Domain::Types::Interfaces::MethodAliasData])

  sig { void }
  def validate
    raise ArgumentError, "Missing required attribute 'name'" if name.blank?
    raise ArgumentError, "Missing required attribute 'identifier'" if identifier.blank?
    raise ArgumentError, "Missing required attribute 'ruby_method_type'" if ruby_method_type.blank?
    raise ArgumentError, "Missing required attribute 'url'" if url.blank?
  end

end
