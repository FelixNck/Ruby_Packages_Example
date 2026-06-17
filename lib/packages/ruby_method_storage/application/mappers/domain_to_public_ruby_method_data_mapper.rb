# typed: strict
# frozen_string_literal: true

# Mapper to convert Domain RubyMethod models to Public Data RubyMethodData
class Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyMethodDataMapper
  sig do
    params(ruby_method: Packages::RubyMethodStorage::Domain::Models::RubyMethod).
      returns(Packages::RubyMethodStorage::Public::Data::RubyMethodData)
  end
  def self.build_public_data(ruby_method:)
    ruby_method.id

    Packages::RubyMethodStorage::Public::Data::RubyMethodData.new(
      name: ruby_method.name,
      identifier: ruby_method.identifier,
      ruby_method_type: ruby_method.ruby_method_type,
      url: ruby_method.url,
      description: ruby_method.description,
      detail_html: ruby_method.detail_html,
      ruby_class_data_struct:
        Packages::RubyMethodStorage::Application::Mappers::DomainToPublicRubyClassDataMapper.build_public_data(
          ruby_class: Packages::RubyMethodStorage::Domain::Models::RubyClass.new(ruby_class_data: ruby_method.ruby_class)
        ),
      call_examples: ruby_method.call_examples&.map(&:example_text),
      aliases: ruby_method.aliases&.map(&:alias_name)
    )
  end
end
