# typed: strict
# frozen_string_literal: true

# Adapter to map Public RubyClassData to Domain RubyClassData interface
class Packages::RubyMethodStorage::Application::Mappers::PublicToDomainRubyClassDataMapper
  extend T::Sig
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyClassData

  sig { params(public_data: Packages::RubyMethodStorage::Public::Interfaces::RubyClassData).void }
  def initialize(public_data)
    @public_data = T.let(public_data, Packages::RubyMethodStorage::Public::Interfaces::RubyClassData)
  end

  sig { override.returns(String) }
  def name
    @public_data.name
  end

  sig { override.returns(String) }
  def ruby_class_type
    @public_data.ruby_class_type
  end

  sig { override.returns(String) }
  def url
    @public_data.url
  end
end
