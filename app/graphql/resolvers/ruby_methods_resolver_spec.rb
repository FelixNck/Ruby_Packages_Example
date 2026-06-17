# typed: strict
# frozen_string_literal: true

RSpec.describe Resolvers::RubyMethodsResolver do
  let(:stubbed_data) do
    [
      Packages::RubyMethodStorage::Public::Data::RubyMethodData.new(
        name: 'to_i',
        identifier: 'to_i',
        ruby_method_type: 'instance_method',
        url: 'https://ruby-doc.org/core/to_i.html',
        description: 'Converts the object to an integer.',
        detail_html: '<p>Converts the object to an integer.</p>',
        ruby_class_data_struct: Packages::RubyMethodStorage::Public::Data::RubyClassData.new(
          name: 'Array',
          ruby_class_type: 'class',
          url: 'https://ruby-doc.org/core/Array.html'
        ),
        call_examples: ['array.to_i'],
        aliases: ['to_integer']
      )
    ]
  end

  let(:ruby_method_storage_queries) { instance_double(Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.class) }

  before do
    allow(Packages::RubyMethodStorage::Public::RubyMethodStorage).
      to receive(:queries).
           and_return(ruby_method_storage_queries)

    allow(ruby_method_storage_queries).
      to receive(:list_of_ruby_methods).
           and_return(stubbed_data)
  end

  it 'returns the list of ruby methods from RubyMethodStorage' do
    query = <<~GRAPHQL
      {
        rubyMethods {
          name
          identifier
          rubyMethodType
          url
          description
          detailHtml
          rubyClassDataStruct {
            name
          }
          callExamples
          aliases
        }
      }
    GRAPHQL



    result = send_graphql_query(query:)

    expect(result).to include(
      data: {
        rubyMethods: [
          {
            name: 'to_i',
            identifier: 'to_i',
            rubyMethodType: 'instance_method',
            url: 'https://ruby-doc.org/core/to_i.html',
            description: 'Converts the object to an integer.',
            detailHtml: '<p>Converts the object to an integer.</p>',
            rubyClassDataStruct: {
              name: 'Array'
            },
            callExamples: ['array.to_i'],
            aliases: ['to_integer']
          }
        ]
      }
    )
  end
end
