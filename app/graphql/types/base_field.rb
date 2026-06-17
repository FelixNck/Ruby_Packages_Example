# typed: strict
# frozen_string_literal: true

module Types
  # BaseField is the base class for all fields in the GraphQL schema.
  class BaseField < GraphQL::Schema::Field
    argument_class Types::BaseArgument
  end
end
