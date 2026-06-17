import { gql } from '@apollo/client'

const RUBY_CLASSES_QUERY = gql`
  query GetRubyClasses {
    rubyClasses {
      name
      rubyClassType
      url
      rubyMethods {
        identifier
        name
      }
    }
  }
`

export default RUBY_CLASSES_QUERY
