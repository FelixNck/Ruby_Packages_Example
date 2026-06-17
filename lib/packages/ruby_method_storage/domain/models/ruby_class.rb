# typed: strict
# frozen_string_literal: true

# Domain Model for Ruby classes
# This model represents a Ruby class in the domain layer.
class Packages::RubyMethodStorage::Domain::Models::RubyClass
  RubyClassData = T.type_alias { Packages::RubyMethodStorage::Domain::Types::Interfaces::RubyClassData }

  sig { returns(String) }
  attr_reader :name

  sig { returns(String) }
  attr_reader :ruby_class_type

  sig { returns(String) }
  attr_reader :url

  private

  sig { params(name: String).returns(String) }
  attr_writer :name

  sig { params(ruby_class_type: String).returns(String) }
  attr_writer :ruby_class_type

  sig { params(url: String).returns(String) }
  attr_writer :url

  public

  sig { params(ruby_class_data: RubyClassData).void }
  def initialize(ruby_class_data:)
    @name = T.let(ruby_class_data.name, String)
    @ruby_class_type = T.let(ruby_class_data.ruby_class_type, String)
    @url = T.let(ruby_class_data.url, String)
  end

  sig { returns(Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct) }
  def to_data_model
    Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct.new(
      name: name,
      ruby_class_type: ruby_class_type,
      url: url
    )
  end

end
