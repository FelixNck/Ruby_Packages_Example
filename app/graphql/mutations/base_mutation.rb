# typed: strict
# frozen_string_literal: true

module Mutations
  # BaseMutation is the base class for all mutations in the GraphQL schema.
  class BaseMutation < GraphQL::Schema::RelayClassicMutation
    argument_class Types::BaseArgument
    field_class Types::BaseField
    input_object_class Types::BaseInputObject
    object_class Types::BaseObject
  end
end
