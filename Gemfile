source "https://rubygems.org"
ruby "4.0.10"

# Core
# ----------------------------------------
gem "rails", "~> 8.1.4", ">= 8.1.4.1"

# Database
# ----------------------------------------
gem "pg", "~> 1.6"

# Deploy
# ----------------------------------------
gem "bootsnap", require: false
gem "thin"

# Auth
# ----------------------------------------
gem "devise", "~> 5.0"

# Assets
# ----------------------------------------
gem "jquery-rails"
gem "mediaelement_rails"
gem "rails_serve_static_assets", group: :production
gem "sprockets-rails"

# Views
# ----------------------------------------
gem "haml"
gem "kaminari"
gem "rails-i18n"

# Model
# ----------------------------------------
gem "aws-sdk-s3", "~> 1"
gem "carrierwave", "~> 3.1"
gem "fog-aws"

# Debug
# ----------------------------------------
gem "exception_notification", "~> 2.6.1"
gem "bugsnag", "~> 6.8"
gem "lograge"

group :development do
  gem "listen"
  gem "rubocop", require: false
  gem "spring"
  gem "web-console"
end

group :development, :test do
  gem "ci_reporter"
  gem "database_cleaner"
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "dotenv-rails"
  gem "launchy"
  gem "machinist"
  gem "rails-controller-testing"
  gem "rspec-activemodel-mocks" # to use stub_model
  gem "rspec-rails"
  gem "simplecov", require: false
  gem "simplecov-rcov", require: false
  gem "turnip"
end
