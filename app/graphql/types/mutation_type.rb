# typed: strict
# frozen_string_literal: true

module Types
  # MutationType is the root mutation type for the GraphQL schema.
  class MutationType < Types::BaseObject
    # TODO: remove me
    field :test_field, mutation: Mutations::TestFieldMutation

    # TODO: put all fields here and use resolvers with accompanying graphql_request specs for their return values
  end
end
