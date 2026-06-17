import React from 'react'
import { createBrowserRouter, RouterProvider } from 'react-router-dom'
import GraphiQLPage from '../components/graphiql/GraphiQlPage'
import RubyClassDetailPage from '../components/ruby-class-detail/RubyClassDetailPage'
import RubyClassesListPage from '../components/ruby-classes-list/RubyClassesListPage'
import RubyMethodDetailPage from '../components/ruby-method-detail/RubyMethodDetailPage'
import RubyMethodOfTheDayPage from '../components/ruby-method-of-the-day/RubyMethodOfTheDayPage'
import RubyMethodsListPage from '../components/ruby-methods-list/RubyMethodsListPage'

const routes = [
  {
    path: '/',
    element: <RubyMethodOfTheDayPage />
  },
  {
    path: '/classes',
    element: <RubyClassesListPage />
  },
  {
    path: '/classes/:name',
    element: <RubyClassDetailPage />
  },
  {
    path: '/methods',
    element: <RubyMethodsListPage />
  },
  {
    path: '/:rubyClass/:identifier',
    element: <RubyMethodDetailPage />
  }
]

if (process.env.NODE_ENV === 'development') {
  routes.push({
    path: '/graphiql',
    element: <GraphiQLPage />
  })
}

const router = createBrowserRouter(routes)

const AppRouter: React.FC = () => {
  return <RouterProvider router={router} />
}

export default AppRouter
