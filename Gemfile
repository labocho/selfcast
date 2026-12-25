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
gem "puma"

# Auth
# ----------------------------------------
gem "devise", "~> 5.0"

# Assets
# ----------------------------------------
gem "jquery-rails"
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
gem "bugsnag", "~> 6.8"
gem "lograge"

group :development do
  gem "rubocop", require: false
  gem "web-console"
end

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "dotenv-rails"
  gem "rails-controller-testing"
  gem "rspec-activemodel-mocks" # to use stub_model
  gem "rspec-rails"
end
