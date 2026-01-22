# frozen_string_literal: true

source "https://rubygems.org"

# Specify your gem's dependencies in ruby-tictactoe.gemspec
gemspec

gem "rake", "~> 13.0", require: false
gem "irozuku", "~> 0.1.0"

group :development do
  gem "standard", "~> 1.3", require: false
end

group :test do
  gem "simplecov", "~> 0.22", require: false
end

group :development, :test do
  gem "rspec", "~> 3.0", require: false
  gem "steep", "~> 1.7", require: false
  gem "rbs-inline", "~> 0.8", require: false
end
