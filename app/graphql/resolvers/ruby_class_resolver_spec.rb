# typed: strict
# frozen_string_literal: true

RSpec.describe Resolvers::RubyClassResolver do
  let(:stubbed_data) do
    Packages::RubyMethodStorage::Public::Data::RubyClassData.new(
      name: 'Array',
      ruby_class_type: 'class',
      url: 'https://ruby-doc.org/core/Array.html'
    )
  end

  let(:ruby_method_storage_queries) { instance_double(Packages::RubyMethodStorage::Public::RubyMethodStorage.queries.class) }

  before do
    allow(Packages::RubyMethodStorage::Public::RubyMethodStorage).
      to receive(:queries).
           and_return(ruby_method_storage_queries)

    allow(ruby_method_storage_queries).
      to receive(:find_ruby_class_by_name).
           with(name: 'Array').
           and_return(stubbed_data)
  end

  it 'returns the wanted ruby class from RubyMethodStorage' do
    query = <<~GRAPHQL
      {
        rubyClass(name: "Array") {
          name
          rubyClassType
          url
        }
      }
    GRAPHQL

    result = send_graphql_query(query:)

    expect(result).to include(
      data: {
        rubyClass: {
          name: 'Array',
          rubyClassType: 'class',
          url: 'https://ruby-doc.org/core/Array.html'
        }
      }
    )
  end
end
