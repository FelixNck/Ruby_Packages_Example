# typed: strict
# frozen_string_literal: true

require 'json'

# Database seeder for Ruby methods and classes
# This module seeds Ruby methods and their associated classes from a JSON file.
# It creates or finds existing Ruby classes and methods, and associates them with call examples and aliases.
module RubyMethodSeeder
  module_function

  sig { void }
  def seed_from_file
    file = Rails.root.join('db', 'data.json').read
    data = JSON.parse(file)
    data.each { |class_data_hash| seed_ruby_class(class_data_hash) }
  end

  sig { params(class_data_hash: T::Hash[String, T.untyped]).void }
  def seed_ruby_class(class_data_hash)
    ruby_class = create_ruby_class(class_data_hash)
    class_data_hash['methods'].each { |method| seed_ruby_method(method, ruby_class) }
  end

  sig { params(class_data_hash: T::Hash[String, T.untyped]).returns(Packages::RubyMethodStorage::Public::Data::RubyClassData) }
  def create_ruby_class(class_data_hash)
    ruby_class_data = Packages::RubyMethodStorage::Public::Data::RubyClassData.new(
      name: class_data_hash['name'],
      ruby_class_type: class_data_hash['type'],
      url: class_data_hash['url']
    )
    Packages::RubyMethodStorage::Public::RubyMethodStorage.services.add_new_ruby_class(ruby_class_data: ruby_class_data)
  end

  sig { params(method_data: T::Hash[String, T.untyped], ruby_class: Packages::RubyMethodStorage::Public::Data::RubyClassData).void }
  def seed_ruby_method(method_data, ruby_class)
    method_data = Packages::RubyMethodStorage::Public::Data::RubyMethodData.new(
      name: method_data['name'],
      identifier: method_data['identifier'],
      ruby_method_type: method_data['method_type'],
      url: method_data['url'],
      description: method_data['description'],
      detail_html: method_data['detail_html'],
      ruby_class_data_struct: ruby_class,
      call_examples: method_data['call_examples'],
      aliases: method_data['method_alias_identifiers']
    )
    Packages::RubyMethodStorage::Public::RubyMethodStorage.services.add_new_ruby_method(ruby_method_data: method_data)
  end
end
