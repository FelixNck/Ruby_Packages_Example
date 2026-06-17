# typed: strict
# frozen_string_literal: true

module Types
  # GraphQL type representing a Ruby Method within the API schema.
  class RubyMethodType < Types::BaseObject
    field :name, String, null: false
    field :identifier, String, null: false
    field :ruby_method_type, String, null: false
    field :url, String, null: false
    field :description, String, null: true
    field :detail_html, String, null: true
    field :ruby_class_data_struct, Types::RubyClassType, null: false
    field :call_examples, [String], null: true
    field :aliases, [String], null: true
  end
end
