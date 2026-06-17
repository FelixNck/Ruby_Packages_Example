# typed: strict
# frozen_string_literal: true

# Base class for all phlex UI components
class UIComponents::Base < Phlex::HTML
  extend T::Helpers

  abstract!

  # Include any helpers you want to be available across all components
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::T

  # NOTE: documented here, because phlex needs this method to render, but sorbet won't
  # actually raise an error if it's missing, because it is already defined in
  # the Phlex::HTML parent, which sorbet accepts as valid
  # (https://sorbet.org/docs/abstract#letting-abstract-methods-be-implemented-via-inheritance).
  # Instead, phlex itself will display an error, but won't raise anything.
  sig { abstract.void }
  def view_template; end

  # :nocov:
  if Rails.env.development?
    sig { void }
    def before_template
      comment { "Before #{self.class.name}" }
      super
    end

    sig { void }
    def after_template
      comment { "After #{self.class.name}" }
      super
    end
  end
  # :nocov:
end
