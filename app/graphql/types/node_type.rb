# typed: strict
# frozen_string_literal: true

module Types
  # NodeType is the base interface for all nodes in the GraphQL schema.
  module NodeType
    include Types::BaseInterface
    # Add the `id` field
    include GraphQL::Types::Relay::NodeBehaviors
  end
end
