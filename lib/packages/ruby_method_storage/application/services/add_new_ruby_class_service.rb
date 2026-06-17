# typed: strict
# frozen_string_literal: true

# Service to add a new Ruby class to the storage
class Packages::RubyMethodStorage::Application::Services::AddNewRubyClassService
  private

  sig { returns(Packages::RubyMethodStorage::Public::Interfaces::RubyClassData) }
  attr_reader :ruby_class_data

  sig { returns(Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository) }
  attr_reader :repository

  public

  sig do
    params(
      ruby_class_data: Packages::RubyMethodStorage::Public::Interfaces::RubyClassData,
      repository: Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository
    ).void
  end
  def initialize(ruby_class_data:, repository: Packages::RubyMethodStorage::Application::Repositories::RubyClassRepository.new)
    @ruby_class_data = ruby_class_data
    @repository = repository
  end

  sig { returns(Packages::RubyMethodStorage::Public::Data::RubyClassData) }
  def call
    domain_ruby_class_data = Packages::RubyMethodStorage::Application::Mappers::PublicToDomainRubyClassDataMapper.new(ruby_class_data)

    new_ruby_class = Packages::RubyMethodStorage::Domain::Models::RubyClass.new(ruby_class_data: domain_ruby_class_data)
    repository.persist_ruby_class(ruby_class: new_ruby_class)

    Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyClassDataMapper.build_public_data(ruby_class: new_ruby_class)
  end
end
