# typed: strict
# frozen_string_literal: true

# ignore coverage for this example class for now
# :nocov:

# an example component to demonstrate how to write ui components with phlex and sorbet
class UIComponents::Example < UIComponents::Base
  private

  sig { returns String }
  attr_reader :name

  public

  sig { params(name: String).void }
  def initialize(name: 'World')
    @name = name

    super()
  end

  sig { override.void }
  def view_template
    h1 { "Hello, #{name}!" }
  end
end

# :nocov:
