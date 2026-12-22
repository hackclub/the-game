source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.1.4"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"
# Use PostgreSQL as the database for Active Record
gem "pg", "~> 1.7"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

gem "blazer"

# Maps emoji shortcodes (e.g. :fire:) to their Unicode characters
gem "gemoji"

# dhi.io/ruby has no zoneinfo
gem "tzinfo-data"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

group :development, :test do
  # Load environment variables from .env file
  gem "dotenv-rails"

  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Audits gems for known security defects (use config/bundler-audit.yml to ignore issues)
  gem "bundler-audit", require: false

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", require: false

  gem "letter_opener"
  gem "letter_opener_web", "~> 3.0"
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"

  # Annotate Rails classes with schema information
  gem "annotaterb"

  gem "actual_db_schema"

  gem "bullet", "~> 8.3"
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem "capybara"
  gem "selenium-webdriver"
end

gem "inertia_rails", "~> 3.24"

gem "vite_rails", "~> 3.11"

gem "paper_trail", "~> 17.0"

gem "byebug", "~> 13.0", groups: [ :development, :test ]

gem "faraday", "~> 2.17"

gem "pundit", "~> 2.5"

gem "aasm", "~> 6.0"

gem "acts_as_paranoid", "~> 0.11.0"

gem "airctiverecord"

gem "aws-sdk-s3", "~> 1.200", require: false

gem "omniauth"
gem "omniauth_openid_connect"

gem "kaminari", "~> 1.3"

gem "pg_search", "~> 2.4"

gem "slack-ruby-client"

# Posthog - for user analysis and error monitoring
gem "posthog-ruby"
gem "posthog-rails"

gem "rack-mini-profiler"
gem "stackprof", platforms: :mri
