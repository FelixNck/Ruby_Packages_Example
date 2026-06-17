# typed: strict
# frozen_string_literal: true

# public interface allowing to interact with RubyMethods and RubyClasses
class Packages::RubyMethodStorage::Public::RubyMethodStorage
  sig { returns(Packages::RubyMethodStorage::Application::Services) }
  def self.services
    Packages::RubyMethodStorage::Application::Services.new
  end

  sig { returns(Packages::RubyMethodStorage::Application::Queries) }
  def self.queries
    Packages::RubyMethodStorage::Application::Queries.new
  end

  sig { returns(Packages::RubyMethodStorage::Application::TestingApi) }
  def self.testing_api
    Packages::RubyMethodStorage::Application::TestingApi.new
  end
end
