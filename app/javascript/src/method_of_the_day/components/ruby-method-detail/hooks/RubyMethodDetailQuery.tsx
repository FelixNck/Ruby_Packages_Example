import { gql } from '@apollo/client'

export const RUBY_METHOD_DETAIL_QUERY = gql`
  query GetRubyMethodDetail($identifier: String!, $rubyClass: String!) {
    rubyMethod(identifier: $identifier, rubyClass: $rubyClass) {
      name
      identifier
      rubyMethodType
      url
      description
      detailHtml
      callExamples
      aliases
      rubyClassDataStruct {
        name
        rubyClassType
        url
      }
    }
  }
`

export default RUBY_METHOD_DETAIL_QUERY
