source "https://rubygems.org"

ruby file: ".ruby-version"

gem "rails", "~> 8.1.4"
# Use Puma as the app server
gem "puma", ">= 7.0"
# Use sqlite3 as the database for Active Record (all environments; this app is local-only)
gem "sqlite3", ">= 2.1"
# The modern asset pipeline for Rails
gem "propshaft"
# JavaScript via import maps (no node), Hotwire Turbo for navigation and forms
gem "importmap-rails"
gem "turbo-rails"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Use Active Model has_secure_password
gem "bcrypt", "~> 3.1.7"

gem "will_paginate", "~> 4.0"

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"

  # Static analysis for security vulnerabilities
  gem "brakeman", require: false
  # Audit Gemfile.lock for gems with known vulnerabilities
  gem "bundler-audit", require: false
  # Omakase Ruby styling
  gem "rubocop-rails-omakase", require: false
end

group :development do
  # Access an interactive console on exception pages or by calling 'console' anywhere in the code.
  gem "web-console"
end

group :test do
  # assert_template / assigns in integration tests
  gem "rails-controller-testing"
  # Adds support for Capybara system testing and selenium driver
  gem "capybara"
  gem "selenium-webdriver"
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[windows jruby]
