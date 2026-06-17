import { gql } from '@apollo/client'

export const RUBY_METHOD_OF_THE_DAY = gql`
  query GetRubyMethodOfTheDay {
    methodOfTheDay {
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

export default RUBY_METHOD_OF_THE_DAY
