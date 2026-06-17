# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Application::Services::MethodOfTheDayService do
  describe '.method_of_the_day' do
    subject(:method_of_the_day) { described_class.method_of_the_day }

    let(:ruby_method_data_class) { Packages::RubyMethodStorage::Public::Data::RubyMethodData }

    before do
      allow(Packages::RubyMethodStorage::Public::RubyMethodStorage).
        to receive(:list_of_ruby_methods).
             and_return(all_methods)
    end

    context 'when there are no ruby methods' do
      let(:all_methods) { [] }

      it 'returns nil' do
        expect(method_of_the_day).to be_nil
      end
    end

    context 'when there are ruby methods' do
      let(:method_one) { Packages::RubyMethodStorage::Application::TestingApi.new.ruby_method(method_name: 'method_one') }
      let(:method_two) { Packages::RubyMethodStorage::Application::TestingApi.new.ruby_method(method_name: 'method_two') }
      let(:method_three) { Packages::RubyMethodStorage::Application::TestingApi.new.ruby_method(method_name: 'method_three') }

      let(:all_methods) { [method_one, method_two, method_three] }

      before do
        travel_to(Time.zone.local(2025, 8, 11))
      end

      after { travel_back }

      it 'returns a RubyMethodData' do
        expect(method_of_the_day).to be_a(ruby_method_data_class)
      end

      it 'returns the expected method based on the date' do
        expected_index = ((Time.zone.today.year * 1000) + Time.zone.today.yday) % all_methods.length
        expect(method_of_the_day).to eq(all_methods[expected_index])
      end

      it 'changes output if date changes' do
        today_method = method_of_the_day
        travel_to(Time.zone.today + 1.day)
        expect(described_class.method_of_the_day).not_to eq(today_method)
      end
    end
  end
end
