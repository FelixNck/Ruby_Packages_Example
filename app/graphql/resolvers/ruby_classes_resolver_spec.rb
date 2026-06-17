# typed: strict
# frozen_string_literal: true

RSpec.describe Resolvers::RubyClassesResolver do
  let(:stubbed_data) do
    [
      Packages::RubyMethodStorage::Public::Data::RubyClassData.new(
        name: 'Array',
        ruby_class_type: 'class',
        url: 'https://ruby-doc.org/core/Array.html'
      ),
      Packages::RubyMethodStorage::Public::Data::RubyClassData.new(
        name: 'Hash',
        ruby_class_type: 'class',
        url: 'https://ruby-doc.org/core/Hash.html'
      )
    ]
  end

  let(:ruby_method_storage_queries) { instance_double(Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.class) }

  before do
    allow(Packages::RubyMethodStorage::Public::RubyMethodStorage).
      to receive(:queries).
           and_return(ruby_method_storage_queries)

    allow(ruby_method_storage_queries).
      to receive(:list_of_ruby_classes).
           and_return(stubbed_data)
  end

  it 'returns the list of ruby classes from RubyMethodStorage' do
    query = <<~GRAPHQL
      {
        rubyClasses {
          name
          rubyClassType
          url
        }
      }
    GRAPHQL

    result = send_graphql_query(query:)

    expect(result).to include(
      data: {
        rubyClasses: [
          {
            name: 'Array',
            rubyClassType: 'class',
            url: 'https://ruby-doc.org/core/Array.html'
          },
          {
            name: 'Hash',
            rubyClassType: 'class',
            url: 'https://ruby-doc.org/core/Hash.html'
          }
        ]
      }
    )
  end
end
