# typed: strict
# frozen_string_literal: true

RSpec.describe Mutations::TestFieldMutation do
  it 'returns hello to the passed name' do
    query = <<~GRAPHQL
      mutation($input: TestFieldMutationInput!) {
        testField(input: $input)
      }
    GRAPHQL

    variables = {
      input: {
        name: 'World'
      }
    }

    result = send_graphql_query(query:, variables:)

    expect(result).to eq({ data: { testField: 'Hello, World' } })

    # NOTE: when we have to validate more complex hashes and also only want to
    # validate parts of them, we can use RSpecs `include` / `hash_including`
    # methods:
    #
    # expect(result).to include(data: hash_including(testField: 'Hello World'))
  end
end
