# typed: strict
# frozen_string_literal: true

module Types
  # BaseUnion is the base class for all unions in the GraphQL schema.
  class BaseUnion < GraphQL::Schema::Union
    edge_type_class(Types::BaseEdge)
    connection_type_class(Types::BaseConnection)
  end
end
