# typed: strict
# frozen_string_literal: true

# the base class for all ActiveRecord models. Put here, so the packages don't
# create cyclic dependencies to the root package (where app/models belongs to)
class Packages::Core::Public::ApplicationRecord < ActiveRecord::Base
  extend T::Helpers

  abstract!

  primary_abstract_class
end
