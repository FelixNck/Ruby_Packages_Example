# typed: strict
# frozen_string_literal: true

# Adapter to map Public RubyMethodData to Domain RubyMethodData interface
class Packages::RubyMethodStorage::Application::Mappers::PublicToDomainRubyMethodDataMapper
  extend T::Sig
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyMethodData

  sig { params(public_data: Packages::RubyMethodStorage::Public::Interfaces::RubyMethodData).void }
  def initialize(public_data)
    @public_data = T.let(public_data, Packages::RubyMethodStorage::Public::Interfaces::RubyMethodData)
  end

  sig { override.returns(String) }
  def name
    @public_data.name
  end

  sig { override.returns(String) }
  def identifier
    @public_data.identifier
  end

  sig { override.returns(String) }
  def ruby_method_type
    @public_data.ruby_method_type
  end

  sig { override.returns(String) }
  def url
    @public_data.url
  end

  sig { override.returns(T.nilable(String)) }
  def description
    @public_data.description
  end

  sig { override.returns(T.nilable(String)) }
  def detail_html
    @public_data.detail_html
  end

  sig { override.returns(Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyClassData) }
  def ruby_class_data_struct
    Packages::RubyMethodStorage::Application::Mappers::PublicToDomainRubyClassDataMapper.new(
      @public_data.ruby_class_data_struct
    )
  end

  sig { override.returns(T.nilable(T::Array[Packages::RubyMethodStorage::Domain::Types::Interfaces::CallExampleData])) }
  def call_examples
    @public_data.call_examples&.map do |example|
      Packages::RubyMethodStorage::Application::Mappers::PublicToDomainCallExampleDataMapper.new(
        example
      )
    end
  end

  sig { override.returns(T.nilable(T::Array[Packages::RubyMethodStorage::Domain::Types::Interfaces::MethodAliasData])) }
  def aliases
    @public_data.aliases&.map do |alias_data|
      Packages::RubyMethodStorage::Application::Mappers::PublicToDomainMethodAliasDataMapper.new(
        alias_data
      )
    end
  end
end
