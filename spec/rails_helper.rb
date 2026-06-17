# typed: strict
# frozen_string_literal: true

# This file is copied to spec/ when you run 'rails generate rspec:install'
require_relative 'spec_helper'
require 'capybara/rspec'
ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'
require_relative 'capybara_driver_registrar'
# Prevent database truncation if the environment is production
abort('The Rails environment is running in production mode!') if Rails.env.production?
# Uncomment the line below in case you have `--require rails_helper` in the `.rspec` file
# that will avoid rails generators crashing because migrations haven't been run yet
return unless Rails.env.test?

require 'rspec/rails'
# Add additional requires below this line. Rails is not loaded until this point!

# Requires supporting ruby files with custom matchers and macros, etc, in
# spec/support/ and its subdirectories. Files matching `spec/**/*_spec.rb` are
# run as spec files by default. This means that files in spec/support that end
# in _spec.rb will both be required and run as specs, causing the specs to be
# run twice. It is recommended that you do not name files matching this glob to
# end with _spec.rb. You can configure this pattern with the --pattern
# option on the command line or in ~/.rspec, .rspec or `.rspec-local`.
#
# The following line is provided for convenience purposes. It has the downside
# of increasing the boot-up time by auto-requiring all files in the support
# directory. Alternatively, in the individual `*_spec.rb` files, manually
# require only the support files necessary.
#
# Rails.root.glob('spec/support/**/*.rb').sort_by(&:to_s).each { |f| require f }

# Checks for pending migrations and applies them before tests are run.
# If you are not using ActiveRecord, you can remove these lines.
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => exception
  abort exception.to_s.strip
end

RSpec.configure do |config|
  # Remove this line if you're not using ActiveRecord or ActiveRecord fixtures
  # config.fixture_paths = [
  #   Rails.root.join('spec/fixtures')
  # ]

  # If you're not using ActiveRecord, or you'd prefer not to run each of your
  # examples within a transaction, remove the following line or assign false
  # instead of true.
  config.use_transactional_fixtures = true

  # You can uncomment this line to turn off ActiveRecord support entirely.
  # config.use_active_record = false

  # RSpec Rails uses metadata to mix in different behaviors to your tests,
  # for example enabling you to call `get` and `post` in request specs. e.g.:
  #
  #     RSpec.describe UsersController, type: :request do
  #       # ...
  #     end
  #
  # The different available types are documented in the features, such as in
  # https://rspec.info/features/7-1/rspec-rails
  #
  # You can also this infer these behaviors automatically by location, e.g.
  # /spec/models would pull in the same behavior as `type: :model` but this
  # behavior is considered legacy and will be removed in a future version.
  #
  # To enable this behavior uncomment the line below.
  # config.infer_spec_type_from_file_location!

  # Filter lines from Rails gems in backtraces.
  config.filter_rails_from_backtrace!
  # arbitrary gems may also be filtered via:
  # config.filter_gems_from_backtrace("gem name")

  config.include ActiveSupport::Testing::TimeHelpers
  config.include Spec::Helpers::PhlexViewComponentHelper, type: :phlex_view_component
  config.include Spec::Helpers::GraphQLRequestHelper, type: :graphql_request

  CapybaraDriverRegistrar.new.register_drivers

  Capybara.server = :puma, { Silent: true }
  Capybara.server_host = '0.0.0.0'
  Capybara.server_port = -> {
    server = TCPServer.new('localhost', 0)
    port = server.addr[1]
    server.close
    port
  }.()
  Capybara.app_host = "http://#{Socket.gethostname}:#{Capybara.server_port}"
  Capybara.save_path = Rails.root.join('tmp', 'capybara')
  Capybara.automatic_label_click = true

  config.before(:each, type: :system) do
    # HACK: sorbet will otherwise complain about unknown methods. But we don't
    # really need this level of type checking in this config file.
    T.bind(self, T.untyped)

    driven_by ENV.fetch('RAILS_SYSTEM_TEST_DRIVER', 'selenium_chrome')

    Capybara.page.driver.browser.manage.window.maximize
  end

  config.define_derived_metadata(file_path: Regexp.new('/app/(views|ui-components)/')) do |metadata|
    metadata[:type] = :phlex_view_component
  end

  config.define_derived_metadata(file_path: Regexp.new('/app/controllers/')) do |metadata|
    metadata[:type] = :request
  end

  config.define_derived_metadata(file_path: Regexp.new('/app/graphql/(mutations|resolvers)')) do |metadata|
    metadata[:type] = :graphql_request
  end

  config.define_derived_metadata(file_path: Regexp.new('/spec/system/')) do |metadata|
    metadata[:type] = :system
  end
end
