# typed: strict
# frozen_string_literal: true

# This factory is used for testing purposes to create RubyMethodData instances
class Packages::RubyMethodStorage::Domain::TestingApi::RubyMethodDataFactory
  include Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyMethodData

  sig { params(alias_names: T::Array[String], call_examples: T::Array[String]).void }
  def initialize(alias_names: ['alias_name'], call_examples: [])
    @alias_names = alias_names
    @call_examples = call_examples
  end

  sig { override.returns(String) }
  def name
    'my_method'
  end

  sig { override.returns(String) }
  def identifier
    'MyClass#my_method'
  end

  sig { override.returns(String) }
  def ruby_method_type
    'instance'
  end

  sig { override.returns(String) }
  def url
    'https://example.com'
  end

  sig { override.returns(String) }
  def description
    'test'
  end

  sig { override.returns(String) }
  def detail_html
    '<p>test</p>'
  end

  sig { override.returns(T.nilable(T::Array[String])) }
  def aliases; end

  sig { override.returns(T.nilable(T::Array[String])) }
  def call_examples; end

  sig { override.returns(Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct) }
  # :reek:UtilityFunction
  def ruby_class_data_struct
    Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct.new(
      name: 'MyClass',
      ruby_class_type: 'class',
      url: 'http://example.com'
    )
  end
end
