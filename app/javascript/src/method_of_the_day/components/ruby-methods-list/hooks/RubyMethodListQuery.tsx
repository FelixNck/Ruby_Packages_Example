import { gql } from '@apollo/client'

export const RUBY_METHOD_LIST_QUERY = gql`
  query GetRubyMethodList {
    rubyMethods {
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

export default RUBY_METHOD_LIST_QUERY
