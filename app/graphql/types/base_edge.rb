# typed: strict
# frozen_string_literal: true

module Types
  # BaseEdge is the base class for all edges in the GraphQL schema.
  class BaseEdge < Types::BaseObject
    # add `node` and `cursor` fields, as well as `node_type(...)` override
    include GraphQL::Types::Relay::EdgeBehaviors
  end
end
