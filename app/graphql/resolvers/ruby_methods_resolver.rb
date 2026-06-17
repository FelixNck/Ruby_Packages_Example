# typed: strict
# frozen_string_literal: true

module Resolvers
  # GraphQL Resolver for Ruby Methods
  class RubyMethodsResolver < GraphQL::Schema::Resolver
    type [Types::RubyMethodType], null: false

    sig { returns(T::Array[Packages::RubyMethodStorage::Public::Data::RubyMethodData]) }
    def resolve
      Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.list_of_ruby_methods
    end
  end
end
