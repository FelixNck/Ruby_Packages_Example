# typed: strict
# frozen_string_literal: true

# Adapter to map Domain RubyClass models to Public Data RubyClassData
class Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyClassDataMapper
  sig do
    params(ruby_class: Packages::RubyMethodStorage::Domain::Models::RubyClass).
      returns(Packages::RubyMethodStorage::Public::Data::RubyClassData)
  end
  def self.build_public_data(ruby_class:)
    Packages::RubyMethodStorage::Public::Data::RubyClassData.new(
      name: ruby_class.name,
      ruby_class_type: ruby_class.ruby_class_type,
      url: ruby_class.url
    )
  end
end
