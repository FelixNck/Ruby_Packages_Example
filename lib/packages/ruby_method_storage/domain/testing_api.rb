# typed: strict
# frozen_string_literal: true

# Testing API for the Domain layer of RubyMethodStorage
class Packages::RubyMethodStorage::Domain::TestingApi
  sig { returns(Packages::RubyMethodStorage::Domain::TestingApi::RubyMethodFactory) }
  def ruby_method_factory
    Packages::RubyMethodStorage::Domain::TestingApi::RubyMethodFactory.new
  end

  sig { returns(Packages::RubyMethodStorage::Domain::TestingApi::RubyClassFactory) }
  def ruby_class_factory
    Packages::RubyMethodStorage::Domain::TestingApi::RubyClassFactory.new
  end
end
