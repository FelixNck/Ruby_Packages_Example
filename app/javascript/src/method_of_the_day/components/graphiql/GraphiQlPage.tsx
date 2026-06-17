import { execute, type GraphQLRequest, useApolloClient } from '@apollo/client'
import { type Fetcher } from '@graphiql/toolkit'
import { GraphiQL } from 'graphiql'

import 'graphiql/graphiql.css'
import { GraphQLError, parse } from 'graphql'

const useApolloClientFetcher = (): Fetcher => {
  const client = useApolloClient()

  return async graphQLParams => {
    const operation: GraphQLRequest = {
      ...graphQLParams,
      query: parse(graphQLParams.query),
      operationName: graphQLParams.operationName ?? undefined
    }

    return new Promise((resolve, reject) => {
      execute(client.link, operation).subscribe({
        next: value => {
          resolve({
            data: value.data,
            errors: value.errors?.map(
              // eslint-disable-next-line sonarjs/no-nested-functions
              error =>
                new GraphQLError(error.message, {
                  ...error
                })
            )
          })
        },
        error: reject
      })
    })
  }
}

const GraphiQlPage = () => {
  const fetcher = useApolloClientFetcher()

  return <GraphiQL fetcher={fetcher} />
}

export default GraphiQlPage
