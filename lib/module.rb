# typed: strict
# frozen_string_literal: true

require 'sorbet-runtime'

# include sigs by default in all classes and modules
# https://sorbet.org/docs/sigs#can-i-skip-writing-extend-tsig-everywhere
class Module
  include T::Sig
end
