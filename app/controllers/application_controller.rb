# typed: strict
# frozen_string_literal: true

# :reek:IrresponsibleModule
class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  # allow_browser versions: :modern # TODO: do we want this?

  protect_from_forgery with: :exception
end
