source "https://rubygems.org"

ruby "3.4.7"

# Core
gem 'rails', '~> 8.1.1'

gem 'jbuilder'
gem 'puma', '>= 5.0'
gem 'bootsnap', require: false
gem 'tzinfo-data', platforms: %i[windows jruby]

# Database and Model
gem 'pg', '~> 1.5'
gem 'strong_migrations'

# Front-end
gem 'pagy'
gem 'slim'
gem 'vite_rails'
gem 'turbo-rails'
gem 'stimulus-rails'

# Forms
gem 'simple_form'
gem 'simple_form-tailwind'

# Files
gem "ruby-vips"
gem "aws-sdk-s3"
gem "image_processing", "~> 1.2"
gem "active_storage_validations"

# Authentication and Authorization
gem "pundit"
gem "rolify"
gem "devise"
gem "devise-jwt"

# Notification
gem 'noticed'

# Job
gem 'redis'
gem "sidekiq"
gem "sidekiq-cron"
gem "sidekiq-unique-jobs"

# API
gem "oj"
gem "rswag"
gem "lograge"
gem "rack-cors"
gem "blueprinter"

# Tracking
gem "stackprof"
gem "sentry-ruby"
gem "sentry-rails"

# Seed
gem "faker"
gem "seedbank"

# Others
gem "enumerize"
gem "web-console"
gem "dotenv-rails"
gem "factory_bot_rails"

group :development, :test do
  gem 'rspec-rails'
  gem 'factory_bot_rails'
  gem 'brakeman', require: false
  gem 'debug', platforms: %i[mri windows], require: 'debug/prelude'
end

group :development do
  gem 'bullet'
  gem 'lefthook'
  gem 'annotaterb'
  gem 'i18n-tasks'
  gem 'letter_opener'
  gem 'pgcli-rails'
  gem 'rails-mermaid_erd'
  gem 'ruby-lsp'
  gem 'ruby-lsp-rails'
  gem 'rubocop', require: false
  gem 'rubocop-slim', require: false
  gem 'rubocop-rails', require: false
  gem 'bundler-audit', require: false
  gem 'rubocop-factory_bot', require: false
  gem 'rubocop-performance', require: false
end

group :test do
  gem 'vcr'
  gem 'webmock'
  gem 'capybara'
  gem 'pundit-matchers'
  gem 'shoulda-matchers'
  gem 'selenium-webdriver'
  gem 'rails-controller-testing'
  gem 'simplecov', require: false
end
