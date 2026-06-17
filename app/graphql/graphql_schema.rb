# HACK: unfortunately, the sorbet sigil has to be lowered, because we cannot add a
# sigil to `self.resolve_type` because it overrides a prepend module method
# (https://sorbet.org/docs/unsupported#prepend) from the graphql gem
# typed: true # rubocop:disable Sorbet/HasSigil

# frozen_string_literal: true

# The main GraphQL schema for the application.
class GraphQLSchema < GraphQL::Schema
  mutation(Types::MutationType)
  query(Types::QueryType)

  # For batch-loading (see https://graphql-ruby.org/dataloader/overview.html)
  use GraphQL::Dataloader

  # GraphQL-Ruby calls this when something goes wrong while running a query:
  def self.type_error(err, context) # rubocop:todo Lint/UselessMethodDefinition
    # :nocov:
    # if err.is_a?(GraphQL::InvalidNullError)
    #   # report to your bug tracker here
    #   return nil
    # end
    super
    # :nocov:
  end

  # Union and Interface Resolution
  def self.resolve_type(_abstract_type, _obj, _ctx)
    # :nocov: coverage disabled for now, because we don't currently use this,
    # but it's part of the default setup. Maybe enable coverage later, if we use
    # this method.
    # TODO: Implement this method
    # to return the correct GraphQL object type for `obj`
    raise(GraphQL::RequiredImplementationMissingError)
    # :nocov:
  end

  # Limit the size of incoming queries:
  max_query_string_tokens(5000)

  # Stop validating when it encounters this many errors:
  validate_max_errors(100)

  # Relay-style Object Identification:

  # Return a string UUID for `object`
  sig { params(object: T.untyped, _type_definition: T.untyped, _query_ctx: T.untyped).returns(String) }
  def self.id_from_object(object, _type_definition, _query_ctx)
    # :nocov: coverage disabled for now, because we don't currently use this,
    # but it's part of the default setup. Maybe enable coverage later, if we use
    # this method.
    # For example, use Rails' GlobalID library (https://github.com/rails/globalid):
    object.to_gid_param
    # :nocov:
  end

  # Given a string UUID, find the object
  sig { params(global_id: String, _query_ctx: T.untyped).returns(T.untyped) }
  def self.object_from_id(global_id, _query_ctx)
    # :nocov: coverage disabled for now, because we don't currently use this,
    # but it's part of the default setup. Maybe enable coverage later, if we use
    # this method.
    # For example, use Rails' GlobalID library (https://github.com/rails/globalid):
    GlobalID.find(global_id)
    # :nocov:
  end
end
