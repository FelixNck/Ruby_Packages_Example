# typed: strict
# frozen_string_literal: true

# the base class for all lookbook previews
class UIComponents::BasePreview < Lookbook::Preview
  extend T::Helpers

  abstract!
end
