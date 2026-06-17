# typed: strict
# frozen_string_literal: true

module Resolvers
  # GraphQL Resolver for Ruby Method of the Day
  class RubyMethodOfTheDayResolver < GraphQL::Schema::Resolver
    type Types::RubyMethodType, null: false

    sig { returns(T.nilable(Packages::RubyMethodStorage::Public::Data::RubyMethodData)) }
    def resolve
      Packages::RubyMethodStorage::Public::RubyMethodStorage.services.method_of_the_day
    end
  end
end
