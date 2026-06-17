# typed: strict
# frozen_string_literal: true

# ignore coverage for this example class for now
# :nocov:

# an example view to demonstrate how to write views and how to integrate with lookbook
class Views::Example < Views::Base
  sig { override.void }
  def view_template
    render UIComponents::Example.new(name: 'World', foo: :bar)
  end

  private

  sig { override.returns(String) }
  def page_title
    'Example Page'
  end
end

# :nocov:
