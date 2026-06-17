# typed: strict
# frozen_string_literal: true

# BaseInterface is the base class for all interfaces in the GraphQL schema.
module Types::BaseInterface
  # HACK: sorbet will otherwise complain about unknown methods. But we don't
  # really need this level of type checking in this base type.
  T.bind(self, T.untyped)

  include GraphQL::Schema::Interface
  edge_type_class(Types::BaseEdge)
  connection_type_class(Types::BaseConnection)

  field_class Types::BaseField
end
