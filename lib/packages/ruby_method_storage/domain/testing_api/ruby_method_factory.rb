# typed: strict
# frozen_string_literal: true

# Factory for creating and persisting RubyMethod domain objects in the testing environment
class Packages::RubyMethodStorage::Domain::TestingApi::RubyMethodFactory
  sig do
    params(
      method_name: String,
      ruby_class_data_struct: Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct
    ).returns(Packages::RubyMethodStorage::Domain::Models::RubyMethod)
  end
  def create_unpersisted_ruby_method(
    method_name: 'map',
    ruby_class_data_struct: Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct.new(
      name: 'Array',
      ruby_class_type: 'class',
      url: 'https://ruby-doc.org/Array'
    )
  )
    Packages::RubyMethodStorage::Domain::Models::RubyMethod.new(
      ruby_method_data: Packages::RubyMethodStorage::Domain::Types::RubyMethodDataStruct.new(
        name: method_name,
        identifier: "Array##{method_name}",
        ruby_method_type: 'instance',
        url: "https://ruby-doc.org/Array##{method_name}",
        description: 'A example ruby method',
        detail_html: "<p>#{method_name} is a ruby method</p>",
        ruby_class_data_struct: ruby_class_data_struct
      )
    )
  end
end
