source "https://rubygems.org"

gemspec

gem 'rails', ENV['RAILS_VERSION'] if ENV['RAILS_VERSION']

# Until refinerycms-settings 4.1 and refinerycms-acts-as-indexed 4.0 are released.
gem "refinerycms-settings", git: "https://github.com/refinery/refinerycms-settings", branch: "master"
gem "refinerycms-acts-as-indexed", git: "https://github.com/refinery/refinerycms-acts-as-indexed", branch: "main"
gem "refinerycms-wymeditor", "~> 3.0"

git "https://github.com/refinery/refinerycms", branch: "main" do
  gem "refinerycms"

  group :test do
    gem "refinerycms-testing"
  end
end

# Database Configuration
if !ENV["CI"] || ENV["DB"] == "sqlite3"
  gem "activerecord-jdbcsqlite3-adapter", :platform => :jruby
  gem "sqlite3", :platform => :ruby
end

if !ENV["CI"] || ENV["DB"] == "mysql"
  gem "activerecord-jdbcmysql-adapter", :platform => :jruby
  gem "jdbc-mysql", "= 5.1.13", :platform => :jruby
  gem "mysql2", :platform => :ruby
end

if !ENV["CI"] || ENV["DB"] == "postgresql"
  gem "activerecord-jdbcpostgresql-adapter", :platform => :jruby
  gem "pg", :platform => :ruby
end

gem "jruby-openssl", :platform => :jruby

group :assets do
  gem "sass-rails"
  gem "coffee-rails"
  gem "uglifier"
end

gem 'listen'

# Ruby 3.4+ extracted mutex_m from stdlib, but older Rails versions need it
gem 'mutex_m' if RUBY_VERSION >= '3.4' && ENV['RAILS_VERSION']&.match?(/^~> [67]\./)

gem 'json', '< 3' if ENV['RAILS_VERSION']&.match?(/^~> (6|7|8\.0)\./)

group :test do
  gem "database_cleaner-active_record"
  gem "launchy"
  gem "pry"
  gem "puma"
end

# Load local gems according to Refinery developer preference.
if File.exist? local_gemfile = File.expand_path("../.gemfile", __FILE__)
  eval File.read(local_gemfile)
end
