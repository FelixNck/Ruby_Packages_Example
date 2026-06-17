# typed: strict
# frozen_string_literal: true

# Application-level services for Ruby Method Storage
class Packages::RubyMethodStorage::Application::Services
  RubyClassData = T.type_alias { Packages::RubyMethodStorage::Public::Interfaces::RubyClassData }

  sig { params(ruby_class_data: RubyClassData).returns(Packages::RubyMethodStorage::Public::Data::RubyClassData) }
  def add_new_ruby_class(ruby_class_data:)
    Packages::RubyMethodStorage::Application::Services::AddNewRubyClassService.new(ruby_class_data:).call
  end

  sig do
    params(
      ruby_method_data: Packages::RubyMethodStorage::Public::Interfaces::RubyMethodData
    ).returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData)
  end
  def add_new_ruby_method(ruby_method_data:)
    Packages::RubyMethodStorage::Application::Services::AddNewRubyMethodService.new(ruby_method_data:).call
  end

  sig { returns(T.nilable(Packages::RubyMethodStorage::Public::Data::RubyMethodData)) }
  def method_of_the_day
    Packages::RubyMethodStorage::Application::Services::MethodOfTheDayService.call
  end
end
