# typed: strict
# frozen_string_literal: true

# Domain Model for Ruby Methods
# This model represents a Ruby Method in the domain layer.
# :reek:TooManyInstanceVariables
class Packages::RubyMethodStorage::Domain::Models::RubyMethod
  RubyClass = Packages::RubyMethodStorage::Domain::Models::RubyClass
  RubyMethodData = T.type_alias { Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyMethodData }

  sig { returns(String) }
  attr_reader :name

  sig { returns(String) }
  attr_reader :identifier

  sig { returns(String) }
  attr_reader :ruby_method_type

  sig { returns(String) }
  attr_reader :url

  sig { returns(T.nilable(String)) }
  attr_reader :description

  sig { returns(T.nilable(String)) }
  attr_reader :detail_html

  sig { returns(RubyClass) }
  attr_reader :ruby_class

  sig { returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample]) }
  attr_reader :call_examples

  sig { returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias]) }
  attr_reader :aliases

  sig { returns(T.nilable(String)) }
  attr_reader :id

  private

  sig { params(name: String).returns(String) }
  attr_writer :name

  sig { params(identifier: String).returns(String) }
  attr_writer :identifier

  sig { params(ruby_method_type: String).returns(String) }
  attr_writer :ruby_method_type

  sig { params(url: String).returns(String) }
  attr_writer :url

  sig { params(description: T.nilable(String)).returns(T.nilable(String)) }
  attr_writer :description

  sig { params(detail_html: T.nilable(String)).returns(T.nilable(String)) }
  attr_writer :detail_html

  sig { params(ruby_class: RubyClass).returns(RubyClass) }
  attr_writer :ruby_class

  # rubocop:disable Style/AccessorGrouping
  sig do
    params(call_examples: T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample]).
      returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample])
  end
  attr_writer :call_examples

  sig do
    params(aliases: T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias]).
      returns(T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias])
  end
  attr_writer :aliases
  # rubocop:enable Style/AccessorGrouping

  public

  sig { params(ruby_method_data: RubyMethodData, id: T.nilable(String)).void }
  def initialize(ruby_method_data:, id: nil)
    @name = T.let(ruby_method_data.name, String)
    @identifier = T.let(ruby_method_data.identifier, String)
    @ruby_method_type = T.let(ruby_method_data.ruby_method_type, String)
    @url = T.let(ruby_method_data.url, String)
    @description = T.let(ruby_method_data.description, T.nilable(String))
    @detail_html = T.let(ruby_method_data.detail_html, T.nilable(String))

    @ruby_class = T.let(RubyClass.new(ruby_class_data: ruby_method_data.ruby_class_data_struct), RubyClass)
    @call_examples =
      T.let(
        Array(ruby_method_data.call_examples).map do |data|
          Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample.new(call_example_data: data)
        end,
        T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample]
      )
    @aliases =
      T.let(
        Array(ruby_method_data.aliases).map do |method_alias_data|
          Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias.new(method_alias_data: method_alias_data)
        end,
        T::Array[Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias]
      )
    @id = id
  end

  sig { params(id: String).returns(T.nilable(String)) }
  def set_id(id:)
    raise 'ID is already set' if @id

    @id = T.let(id, T.nilable(String))
  end

  sig { params(call_example: Packages::RubyMethodStorage::Domain::Models::RubyMethod::CallExample).void }
  def add_call_example(call_example:)
    @call_examples << call_example
  end

  sig { params(method_alias: Packages::RubyMethodStorage::Domain::Models::RubyMethod::MethodAlias).void }
  def add_alias(method_alias:)
    @aliases << method_alias
  end
end
