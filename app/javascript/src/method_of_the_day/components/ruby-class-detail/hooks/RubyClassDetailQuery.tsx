import { gql } from '@apollo/client'

const RUBY_CLASS_DETAIL_QUERY = gql`
  query GetRubyClassDetail($name: String!) {
    rubyClass(name: $name) {
      name
      rubyClassType
      url
      rubyMethods {
        name
        identifier
        rubyMethodType
        url
      }
    }
  }
`
export default RUBY_CLASS_DETAIL_QUERY
