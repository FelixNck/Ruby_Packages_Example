# typed: strict
# frozen_string_literal: true

# Service to retrieve the method of the day
class Packages::RubyMethodStorage::Application::Services::MethodOfTheDayService
  sig { returns(T.nilable(Packages::RubyMethodStorage::Public::Data::RubyMethodData)) }
  def self.call
    all_methods = Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.list_of_ruby_methods

    return nil if all_methods.empty?

    index = ((Time.zone.today.year * 1000) + Time.zone.today.yday) % all_methods.length
    all_methods[index]
  end
end
