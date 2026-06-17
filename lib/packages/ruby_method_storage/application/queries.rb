# typed: strict
# frozen_string_literal: true

# Application-level queries for Ruby Method Storage
class Packages::RubyMethodStorage::Application::Queries
  sig { returns(T::Array[Packages::RubyMethodStorage::Public::Data::RubyClassData]) }
  def list_of_ruby_classes
    Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository.new.all_ruby_classes.map do |ruby_class|
      Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyClassDataMapper.build_public_data(ruby_class: ruby_class)
    end
  end

  sig { params(name: String).returns(T.nilable(Packages::RubyMethodStorage::Public::Data::RubyClassData)) }
  def find_ruby_class_by_name(name:)
    ruby_class = Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository.new.find_ruby_class_by_name(name:)

    Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyClassDataMapper.build_public_data(ruby_class: ruby_class)
  end

  sig { returns(T::Array[Packages::RubyMethodStorage::Public::Data::RubyMethodData]) }
  def list_of_ruby_methods
    Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository.new.all_ruby_methods.map do |method|
      Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyMethodDataMapper.build_public_data(ruby_method: method)
    end
  end

  sig { params(identifier: String, ruby_class: String).returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData) }
  def find_ruby_method_by_identifier_and_class(identifier:, ruby_class:)
    ruby_method = Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository.new.find_ruby_method_by_identifier_and_class(
      identifier:,
      ruby_class:
    )

    Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyMethodDataMapper.build_public_data(ruby_method: ruby_method)
  end
end
