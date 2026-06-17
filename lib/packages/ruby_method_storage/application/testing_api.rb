# typed: strict
# frozen_string_literal: true

# Testing API for the Application layer of RubyMethodStorage
class Packages::RubyMethodStorage::Application::TestingApi
  sig { params(method_name: String).returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData) }
  def ruby_method(method_name: 'map')
    method = Packages::RubyMethodStorage::Domain::TestingApi.new.ruby_method_factory.create_unpersisted_ruby_method(method_name:)
    save_method(method:)
    build_method_dto(method_entity: method)
  end

  sig { params(class_name: String).returns(Packages::RubyMethodStorage::Public::Data::RubyClassData) }
  def ruby_class(class_name: 'Array')
    ruby_class = Packages::RubyMethodStorage::Domain::TestingApi.new.ruby_class_factory.create_unpersisted_ruby_class(class_name:)
    save_class(ruby_class:)
    build_class_dto(class_entity: ruby_class)
  end

  sig { params(method_name: String, class_name: String).returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData) }
  def ruby_method_and_class(method_name: 'map', class_name: 'Array')
    ruby_class = create_and_save_class(class_name: class_name)
    method = create_and_save_method(method_name: method_name, ruby_class: ruby_class)
    build_method_dto(method_entity: method)
  end

  private

  sig { params(class_name: String).returns(Packages::RubyMethodStorage::Domain::Models::RubyClass) }
  def create_and_save_class(class_name:)
    ruby_class = Packages::RubyMethodStorage::Domain::TestingApi.new.ruby_class_factory.create_unpersisted_ruby_class(class_name:)
    save_class(ruby_class:)
    ruby_class
  end

  sig do
    params(
      method_name: String,
      ruby_class: Packages::RubyMethodStorage::Domain::Models::RubyClass
    ).returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod)
  end
  def create_and_save_method(method_name:, ruby_class:)
    ruby_class_data_struct = ruby_class.to_data_model
    method = Packages::RubyMethodStorage::Domain::TestingApi.new.ruby_method_factory.create_unpersisted_ruby_method(
      method_name:,
      ruby_class_data_struct:
        ruby_class_data_struct
    )
    save_method(method:)
    method
  end

  sig { params(method: Packages::RubyMethodStorage::Domain::Models::RubyMethod).void }
  def save_method(method:)
    Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository.new.persist_ruby_method(
      ruby_method: method
    )
  end

  sig { params(ruby_class: Packages::RubyMethodStorage::Domain::Models::RubyClass).void }
  def save_class(ruby_class:)
    Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository.new.persist_ruby_class(
      ruby_class: ruby_class
    )
  end

  sig do
    params(method_entity: Packages::RubyMethodStorage::Domain::Models::RubyMethod).returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData)
  end
  def build_method_dto(method_entity:)
    ruby_class = method_entity.ruby_class
    Packages::RubyMethodStorage::Public::Data::RubyMethodData.new(
      name: method_entity.name,
      identifier: method_entity.identifier,
      ruby_method_type: method_entity.ruby_method_type,
      url: method_entity.url,
      description: method_entity.description,
      detail_html: method_entity.detail_html,
      ruby_class_data_struct:
        Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyClassDataMapper.build_public_data(
          ruby_class: Packages::RubyMethodStorage::Domain::Models::RubyClass.new(
            ruby_class_data:
              ruby_class.to_data_model
          )
        ),
      aliases: [],
      call_examples: []
    )
  end

  sig do
    params(class_entity: Packages::RubyMethodStorage::Domain::Models::RubyClass).
      returns(Packages::RubyMethodStorage::Public::Data::RubyClassData)
  end
  def build_class_dto(class_entity:)
    Packages::RubyMethodStorage::Public::Data::RubyClassData.new(
      name: class_entity.name,
      ruby_class_type: class_entity.ruby_class_type,
      url: class_entity.url
    )
  end
end
