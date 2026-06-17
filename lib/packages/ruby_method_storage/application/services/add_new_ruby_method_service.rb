# typed: strict
# frozen_string_literal: true

# Service to add a new Ruby method
class Packages::RubyMethodStorage::Application::Services::AddNewRubyMethodService
  RubyMethodData = T.type_alias { Packages::RubyMethodStorage::Public::Interfaces::RubyMethodData }

  private

  sig { returns(RubyMethodData) }
  attr_reader :ruby_method_data

  sig { returns(T.nilable(Packages::RubyMethodStorage::Domain::Models::RubyMethod)) }
  attr_accessor :ruby_method_entity

  sig { returns(Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository) }
  attr_reader :repository

  public

  sig do
    params(
      ruby_method_data: RubyMethodData,
      repository: Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository
    ).void
  end
  def initialize(ruby_method_data:, repository: Packages::RubyMethodStorage::Application::Repositories::RubyMethodRepository.new)
    @ruby_method_data = ruby_method_data
    @repository = repository
  end

  sig { returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData) }
  def call
    domain_ruby_method_data = Packages::RubyMethodStorage::Application::Mappers::PublicToDomainRubyMethodDataMapper.new(ruby_method_data)

    ruby_method = Packages::RubyMethodStorage::Domain::Services::CreateRubyMethodEntityService.new(
      ruby_method_data: domain_ruby_method_data,
      ruby_method_entity: T.must(ruby_method_entity)
    ).call

    repository.persist_ruby_method(ruby_method: ruby_method)

    Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyMethodDataMapper.build_public_data(ruby_method: ruby_method)
  end
end
