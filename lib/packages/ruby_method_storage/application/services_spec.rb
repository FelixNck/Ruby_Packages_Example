# typed: strict
# frozen_string_literal: true

RSpec.describe Packages::RubyMethodStorage::Application::Services do
  describe '#add_new_ruby_class' do
    let(:service_class) do
      Packages::RubyMethodStorage::Application::Services::AddNewRubyClassService
    end

    let(:service_double) { instance_double(service_class) }

    let(:ruby_class_data) do
      instance_double(Packages::RubyMethodStorage::Public::Interfaces::RubyClassData)
    end

    it 'calls AddNewRubyClassService' do
      allow(service_class).
        to receive(:new).
             with(ruby_class_data:).
             once.
             and_return(service_double)

      allow(service_double).
        to receive(:call).
             once.
             and_return(Packages::RubyMethodStorage::Public::Data::RubyClassData)

      described_class.new.add_new_ruby_class(ruby_class_data:)

      expect(service_double).to have_received(:call).once
    end
  end

  describe '#add_new_ruby_method' do
    let(:service_class) do
      Packages::RubyMethodStorage::Application::Services::AddNewRubyMethodService
    end

    let(:service_double) { instance_double(service_class) }

    let(:ruby_method_data) do
      instance_double(Packages::RubyMethodStorage::Public::Interfaces::RubyMethodData)
    end

    let(:result) do
      instance_double(Packages::RubyMethodStorage::Public::Data::RubyMethodData)
    end

    it 'calls AddNewRubyMethodService' do
      allow(service_class).
        to receive(:new).
             with(ruby_method_data:).
             once.
             and_return(service_double)

      allow(service_double).
        to receive(:call).
             once.
             and_return(result)

      described_class.new.add_new_ruby_method(ruby_method_data:)

      expect(service_double).to have_received(:call).once
    end
  end

  describe '#method_of_the_day' do
    let(:service_class) do
      Packages::RubyMethodStorage::Application::Services::MethodOfTheDayService
    end

    let(:result) do
      instance_double(Packages::RubyMethodStorage::Public::Data::RubyMethodData)
    end

    it 'calls MethodOfTheDayService' do
      allow(service_class).
        to receive(:call).
             once.
             and_return(result)

      described_class.new.method_of_the_day

      expect(service_class).to have_received(:call).once
    end
  end
end
