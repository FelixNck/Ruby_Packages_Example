# typed: strict
# frozen_string_literal: true

# Repository for handling persistence of RubyClass domain objects
class Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository
  RubyClassData = T.type_alias { Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyClassData }

  # Exception raised by the persistence layer when it fails to retrieve a RubyClass
  class RubyClassNotFoundError < StandardError; end

  sig do
    params(
      ruby_class: Packages::RubyMethodStorage::Domain::Models::RubyClass
    ).void
  end
  def persist_ruby_class(ruby_class:)
    Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass.create!(
      name: ruby_class.name,
      ruby_class_type: ruby_class.ruby_class_type,
      url: ruby_class.url
    )
  end

  sig { params(id: String).returns(Packages::RubyMethodStorage::Domain::Models::RubyClass) }
  def find_ruby_class_by_id(id:)
    persisted_ruby_class = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass.find(id)
    build_from_persistence(persisted_ruby_class: persisted_ruby_class)
  rescue ActiveRecord::RecordNotFound
    raise RubyClassNotFoundError, "Ruby class with ID #{id} not found"
  end

  sig { params(name: String).returns(Packages::RubyMethodStorage::Domain::Models::RubyClass) }
  def find_ruby_class_by_name(name:)
    persisted_ruby_class = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass.find_by!(name:)
    build_from_persistence(persisted_ruby_class: persisted_ruby_class)
  rescue ActiveRecord::RecordNotFound
    raise RubyClassNotFoundError, "Ruby class with name #{name} not found"
  end

  sig { returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyClass]) }
  def all_ruby_classes
    persisted_ruby_classes = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass.all.to_a
    persisted_ruby_classes.map do |persisted_ruby_class|
      build_from_persistence(persisted_ruby_class:)
    end
  end

  sig { params(name: T.untyped).returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod]) }
  def ruby_methods_for_ruby_class(name:)
    persisted_ruby_class = Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass.find_by(name:)
    return [] unless persisted_ruby_class

    persisted_ruby_class.ruby_methods.map do |persisted_method|
      Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository.new.build_from_persistence(
        persisted_ruby_method: persisted_method
      )
    end
  end

  private

  sig do
    params(
      persisted_ruby_class: Packages::RubyMethodStorage::Infrastructure::Persistence::Database::RubyClass
    ).returns(Packages::RubyMethodStorage::Domain::Models::RubyClass)
  end
  def build_from_persistence(persisted_ruby_class:)
    ruby_class_data = Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct.new(
      name: persisted_ruby_class.name,
      ruby_class_type: persisted_ruby_class.ruby_class_type,
      url: persisted_ruby_class.url
    )

    Packages::RubyMethodStorage::Domain::Models::RubyClass.new(ruby_class_data: ruby_class_data)
  end
end
