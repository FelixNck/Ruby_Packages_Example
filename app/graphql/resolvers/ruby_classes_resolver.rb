# typed: strict
# frozen_string_literal: true

module Resolvers
  # GraphQL Resolver Class for Ruby Classes
  class RubyClassesResolver < GraphQL::Schema::Resolver
    type [Types::RubyClassType], null: false

    sig { returns(T::Array[Packages::RubyMethodStorage::Public::Data::RubyClassData]) }
    def resolve
      Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.list_of_ruby_classes
    end
  end
end
