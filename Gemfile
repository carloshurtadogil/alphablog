source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby file: '.ruby-version'

gem 'rails', '~> 7.0.8'
# Rails < 7.1 breaks with concurrent-ruby >= 1.3.5 (Logger no longer required); remove at Rails 7.1
gem 'concurrent-ruby', '< 1.3.5'
# Use Puma as the app server
gem 'puma', '~> 6.4'
# Use sqlite3 as the database for Active Record (all environments; this app is local-only)
gem 'sqlite3', '~> 1.4'
# Asset pipeline (replaced by Propshaft at Rails 8)
gem 'sprockets-rails'
# JavaScript via import maps (no node), Hotwire Turbo for navigation and forms
gem 'importmap-rails'
gem 'turbo-rails'
# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
gem 'jbuilder', '~> 2.7'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false

# Use Active Model has_secure_password
gem 'bcrypt', '~> 3.1.7'

gem 'will_paginate', '~> 4.0'
gem 'rails-controller-testing'

# Ruby 3.1 no longer ships these as default gems; the mail gem needs them
gem 'net-smtp', require: false
gem 'net-imap', require: false
gem 'net-pop', require: false

group :development, :test do
  gem 'debug', platforms: %i[mri mingw x64_mingw]
end

group :development do
  # Access an interactive console on exception pages or by calling 'console' anywhere in the code.
  gem 'web-console', '>= 4.1.0'
  gem 'listen', '~> 3.3'
end

group :test do
  # Adds support for Capybara system testing and selenium driver
  gem 'capybara', '>= 3.26'
  gem 'selenium-webdriver'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]
