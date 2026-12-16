require 'rubygems'

# Configure Rails Environment
ENV["RAILS_ENV"] ||= 'test'

require File.expand_path("../dummy/config/environment", __FILE__)

require 'rspec/rails'
require 'capybara/rspec'

Rails.backtrace_cleaner.remove_silencers!

RSpec.configure do |config|
  config.mock_with :rspec
  config.filter_run :focus => true
  config.run_all_when_everything_filtered = true

  # Rails shares the transaction's connection with Capybara's server thread,
  # so JavaScript specs see records the example creates.
  config.use_transactional_fixtures = true
end

# Firefox, as refinerycms itself uses: Capybara 3.40 resets Chrome sessions
# with a CDP call current Chrome rejects ("* is not a valid URL").
ENV['SE_AVOID_STATS'] = 'true'
Capybara.server = :puma, { Silent: true }
Capybara.javascript_driver = :selenium_headless

# Requires supporting files with custom matchers and macros, etc,
# in ./support/ and its subdirectories including factories.
([Rails.root.to_s] | ::Refinery::Plugins.registered.pathnames).map{|p|
  Dir[File.join(p, 'spec', 'support', '**', '*.rb').to_s]
}.flatten.sort.each do |support_file|
  require support_file
end
