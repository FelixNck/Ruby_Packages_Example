# typed: strict
# frozen_string_literal: true

# an example lookbook preview to demonstrate how to preview ui components
class UIComponents::ExamplePreview < UIComponents::BasePreview
  sig { returns(T::Hash[T.untyped, T.untyped]) }
  def default
    render UIComponents::Example.new
  end

  # NOTE: the sorbet sigil needs to be `T::Sig::WithoutRuntime.sig`, because
  # otherwise lookbooks magic won't detect the scenarios parameters
  # NOTE: when the parameter value is empty, lookbook passes `nil` instead of an
  # empty string. Because of this, the parameter has to be nilable and
  # explicitly cast to String later
  T::Sig::WithoutRuntime.sig { params(name: T.nilable(String)).returns(T::Hash[T.untyped, T.untyped]) }
  # @param name text "the name to greet"
  def configurable(name: 'User')
    render UIComponents::Example.new(name: name.to_s)
  end
end
