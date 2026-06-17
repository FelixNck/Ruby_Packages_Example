# typed: strict
# frozen_string_literal: true

# Factory for creating and persisting RubyClass domain objects in the testing environment
class Packages::RubyMethodStorage::Domain::TestingApi::RubyClassFactory
  sig { params(class_name: String).returns(Packages::RubyMethodStorage::Domain::Models::RubyClass) }
  def create_unpersisted_ruby_class(class_name: 'Array')
    Packages::RubyMethodStorage::Domain::Models::RubyClass.new(
      ruby_class_data: Packages::RubyMethodStorage::Domain::Types::RubyClassDataStruct.new(
        name: class_name,
        ruby_class_type: 'class',
        url: "https://ruby-doc.org/#{class_name}"
      )
    )
  end
end
