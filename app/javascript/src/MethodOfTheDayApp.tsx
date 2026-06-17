import { StrictMode } from 'react'
import ReactDOM from 'react-dom/client'
import ApolloGraphQLProvider from './method_of_the_day/apollo_graphql_provider'
import AppRouter from './method_of_the_day/routes-manager/Router'

export const MethodOfTheDayApp = () => (
  <StrictMode>
    <ApolloGraphQLProvider>
      <div className="p-4 min-h-screen bg-gray-900 text-gray-100">
        <AppRouter />
      </div>
    </ApolloGraphQLProvider>
  </StrictMode>
)

export const mount = () => {
  const rootElement = document.getElementById('backend-app-root')

  if (rootElement) {
    const root = ReactDOM.createRoot(rootElement)

    root.render(<MethodOfTheDayApp />)
  }
}
