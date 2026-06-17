import { ApolloClient, ApolloProvider, InMemoryCache } from '@apollo/client'
import { type ReactNode } from 'react'

// TODO: add authentication
const client = new ApolloClient({
  uri: '/graphql',
  cache: new InMemoryCache()
})

interface ApolloGraphQLProviderProps {
  children: ReactNode
}

const ApolloGraphQLProvider = ({ children }: ApolloGraphQLProviderProps) => (
  <ApolloProvider client={client}>{children}</ApolloProvider>
)

export default ApolloGraphQLProvider
