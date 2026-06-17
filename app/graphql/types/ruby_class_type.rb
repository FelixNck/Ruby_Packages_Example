# typed: strict
# frozen_string_literal: true

module Types
  # GraphQL type representing a Ruby class within the API schema.
  class RubyClassType < Types::BaseObject
    field :name, String, null: false
    field :ruby_class_type, String, null: false
    field :url, String
    field :ruby_methods, [Types::RubyMethodType], null: true
  end
end
