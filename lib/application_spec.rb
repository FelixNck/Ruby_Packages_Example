# typed: strict
# frozen_string_literal: true

RSpec.describe 'application' do # rubocop:todo RSpec/DescribeClass
  it 'works' do # rubocop:todo Lint/EmptyBlock, RSpec/NoExpectationExample, RSpec/ExampleWording
  end

  context 'when foo' do
    it 'bar' do
      expect(1).to eq(1) # rubocop:todo RSpec/IdenticalEqualityAssertion, RSpec/ExpectActual
    end
  end
end
