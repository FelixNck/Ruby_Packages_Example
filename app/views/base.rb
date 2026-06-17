# typed: strict
# frozen_string_literal: true

# Base class for all phlex views. Defines hooks for using a layout and should
# provide basic information needed in all views (like current_user or flash)
class Views::Base < UIComponents::Base
  extend T::Helpers

  abstract!

  private

  sig { returns(NilClass) }
  attr_reader :current_user

  sig { returns(T.nilable(String)) }
  attr_reader :flash

  public

  sig { params(current_user: NilClass, flash: T.nilable(String)).void }
  def initialize(current_user: nil, flash: nil)
    # TODO: currently not in use and fails coverage checks. Add to coverage
    # whenever we have any view (which should inherit from this class).
    # :nocov:
    @current_user = current_user
    @flash = flash

    super()
    # :nocov:
  end

  sig { void }
  def around_template
    # TODO: currently not in use and fails coverage checks. Add to coverage
    # whenever we have any view (which should inherit from this class).
    # :nocov:
    render layout.new(page_title:, current_user:, flash:, **layout_options) do
      super
    end
    # :nocov:
  end

  private

  sig { abstract.returns(String) }
  def page_title; end

  sig { returns(T.class_of(Views::Layouts::Base)) }
  def layout
    # TODO: currently not in use and fails coverage checks. Add to coverage
    # whenever we have a default layout.
    # :nocov:
    Views::Layouts::Base
    # :nocov:
  end

  sig { returns(T::Hash[Symbol, T.untyped]) }
  def layout_options
    # TODO: currently not in use and fails coverage checks. Add to coverage
    # whenever we have any view (which should inherit from this class).
    # :nocov:
    {}
    # :nocov:
  end
end
