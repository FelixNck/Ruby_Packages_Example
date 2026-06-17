# typed: strict
# frozen_string_literal: true

# Represents the input data structure for a Ruby method within the public API
class Packages::RubyMethodStorage::Public::Data::RubyMethodData < T::Struct
  include Packages::RubyMethodStorage::Public::Interfaces::RubyMethodData

  const :name, String
  const :identifier, String
  const :ruby_method_type, String
  const :url, String
  const :description, T.nilable(String)
  const :detail_html, T.nilable(String)
  const :ruby_class_data_struct, Packages::RubyMethodStorage::Public::Data::RubyClassData
  const :call_examples, T.nilable(T::Array[String])
  const :aliases, T.nilable(T::Array[String])
end
