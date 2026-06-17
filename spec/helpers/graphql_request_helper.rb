# typed: strict
# frozen_string_literal: true

require 'rspec/rails'

# helper to send graphql requests in request specs
module Spec::Helpers::GraphQLRequestHelper
  extend ActiveSupport::Concern

  include RSpec::Rails::RequestExampleGroup # imitating `type: :request`

  sig { params(query: String, variables: T::Hash[Symbol, T.untyped]).returns(T::Hash[Symbol, T.untyped]) }
  def send_graphql_query(query:, variables: {})
    # TODO: add headers and authentication whenever we add the latter
    integration_session.post Rails.application.routes.url_helpers.graphql_path, params: { query:, variables: variables.to_json }
    JSON.parse(integration_session.response.body).deep_symbolize_keys
  end

  # NOTE: without this block, the respective callback from
  # RSpec::Rails::RequestExampleGroup is executed, which isn't valid here but
  # should only be executed in specs
  included {} # rubocop:disable Lint/EmptyBlock
end
