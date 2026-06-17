# typed: strict
# frozen_string_literal: true

module Types
  # BaseInputObject is the base class for all input objects in the GraphQL schema.
  class BaseInputObject < GraphQL::Schema::InputObject
    argument_class Types::BaseArgument
  end
end
