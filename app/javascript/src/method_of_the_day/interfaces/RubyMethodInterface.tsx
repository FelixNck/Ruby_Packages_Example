import { RubyClass } from './RubyClassInterface'

export interface RubyMethod {
  name: string
  identifier: string
  rubyMethodType: string
  url: string
  description: string
  detailHtml: string
  rubyClassDataStruct: RubyClass
  callExamples: string[]
  aliases: string[]
}
