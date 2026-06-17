# typed: strict
# frozen_string_literal: true

module Types
  # The root query type for the GraphQL schema.
  class QueryType < Types::BaseObject
    include GraphQL::Types::Relay::HasNodeField
    include GraphQL::Types::Relay::HasNodesField

    description 'Use sub-fields to get the current state of the application'

    field(
      :ruby_classes,
      resolver: Resolvers::RubyClassesResolver,
      description: 'Get all Ruby classes'
    )

    field(
      :ruby_class,
      resolver: Resolvers::RubyClassResolver,
      description: 'Get a single Ruby class by name'
    )

    field(
      :ruby_methods,
      resolver: Resolvers::RubyMethodsResolver,
      description: 'Get all Ruby Methods'
    )

    field(
      :ruby_method,
      resolver: Resolvers::RubyMethodResolver,
      description: 'Get a single Ruby method by identifier'
    )

    field(
      :method_of_the_day,
      resolver: Resolvers::RubyMethodOfTheDayResolver,
      description: 'Get the Ruby Method of the Day'
    )

    sig { params(id: String).returns(T.untyped) }
    def node(id:)
      # :nocov: coverage disabled for now, because we don't currently use this,
      # but it's part of the default setup. Maybe enable coverage later, if we use
      # this method.
      context.schema.object_from_id(id, context)
      # :nocov:
    end

    sig { params(ids: T::Array[String]).returns(T::Enumerable[T.untyped]) }
    def nodes(ids:)
      # :nocov: coverage disabled for now, because we don't currently use this,
      # but it's part of the default setup. Maybe enable coverage later, if we use
      # this method.
      ids.map { |id| context.schema.object_from_id(id, context) }
      # :nocov:
    end
  end
end
