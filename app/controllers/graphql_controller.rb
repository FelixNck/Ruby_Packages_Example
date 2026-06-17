# typed: strict
# frozen_string_literal: true

# Entrypoint for all graphql queries on the API
class GraphQLController < ApplicationController
  skip_before_action :verify_authenticity_token
  # If accessing from outside this domain, nullify the session
  # This allows for outside API access while preventing CSRF attacks,
  # but you'll have to authenticate your user separately
  # protect_from_forgery with: :null_session

  sig { void }
  # :reek:TooManyStatements
  # execute the GraphQL query
  def execute
    variables = prepare_variables(params[:variables])
    query = params[:query]
    operation_name = params[:operationName]
    context = {
      # Query context goes here, for example:
      # current_user: current_user,
    }
    result = GraphQLSchema.execute(query, variables: variables, context: context, operation_name: operation_name)
    render json: result
  rescue StandardError => exception
    # :nocov: because of environment check thats false in test
    raise exception unless Rails.env.development?

    handle_error_in_development(exception)
    # :nocov:
  end

  private

  sig { params(variables_param: T.anything).returns(T.untyped) }
  # :reek:NilCheck
  # :reek:FeatureEnvy
  # :reek:TooManyStatements
  # Handle variables in form data, JSON body, or a blank value
  def prepare_variables(variables_param)
    # :nocov: part of the default graphql setup. We might never use all of these
    case variables_param
    when String
      if variables_param.present?
        JSON.parse(variables_param) || {}
      else
        {}
      end
    when Hash
      variables_param
    when ActionController::Parameters
      variables_param.to_unsafe_hash # GraphQL-Ruby will validate name and type of incoming variables.
    when nil
      {}
    else
      raise ArgumentError, "Unexpected parameter: #{variables_param}"
    end
    # :nocov:
  end

  sig { params(exception: Exception).void }
  # :reek:DuplicateMethodCall
  # :reek:FeatureEnvy
  def handle_error_in_development(exception)
    # :nocov: only used in development. Also part of the default graphql configuration
    logger.error exception.message

    backtrace = exception.backtrace
    logger.error backtrace.join("\n") if backtrace

    render json: { errors: [{ message: exception.message, backtrace: exception.backtrace }], data: {} }, status: :internal_server_error
    # :nocov:
  end
end
