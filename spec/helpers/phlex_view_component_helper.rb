# typed: strict
# frozen_string_literal: true

# providing a render function for phlex component specs according to https://www.phlex.fun/components/testing.html#working-with-rails
module Spec::Helpers::PhlexViewComponentHelper
  sig { returns(ActionView::TestCase::TestController) }
  def test_controller
    # TODO: currently not in use and fails coverage checks. Add to coverage
    # whenever we have any view class (which the should automatically use this helper in its specs).
    # :nocov:
    @test_controller ||= T.let(ActionView::TestCase::TestController.new, T.nilable(ActionView::TestCase::TestController))
    # :nocov:
  end

  delegate :view_context, to: :test_controller
  delegate :render, to: :view_context
end
