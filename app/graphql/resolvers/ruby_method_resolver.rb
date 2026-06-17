# typed: strict
# frozen_string_literal: true

module Resolvers
  # GraphQL Resolver for Ruby Methods
  class RubyMethodResolver < GraphQL::Schema::Resolver
    type Types::RubyMethodType, null: false
    argument :identifier, String, required: true
    argument :ruby_class, String, required: true

    sig { params(identifier: String, ruby_class: String).returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData) }
    def resolve(identifier:, ruby_class:)
      Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.find_ruby_method_by_identifier_and_class(
        identifier: identifier,
        ruby_class: ruby_class
      )
    end
  end
end
