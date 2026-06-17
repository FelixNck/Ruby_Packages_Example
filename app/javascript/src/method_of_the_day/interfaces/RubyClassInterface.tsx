import { RubyMethod } from './RubyMethodInterface'

export interface RubyClass {
  name: string
  rubyClassType: string
  url: string
  rubyMethods: RubyMethod[]
}
