# typed: strict
# frozen_string_literal: true

module Resolvers
  # GraphQL Resolver Class for single Ruby Class
  class RubyClassResolver < GraphQL::Schema::Resolver
    type Types::RubyClassType, null: true
    argument :name, String, required: true

    sig { params(name: String).returns(T.nilable(Packages::RubyMethodStorage::Public::Data::RubyClassData)) }
    def resolve(name:)
      Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.find_ruby_class_by_name(name:)
    end
  end
end
