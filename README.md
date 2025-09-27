
# 🚀 iOS CI/CD with Fastlane & GitHub Actions

This repository is configured with **CI/CD** using **GitHub Actions** and **Fastlane** for automating unit tests, builds, and deployments.

---

## 📂 Project Setup

### 1. Install Required Tools

Make sure you have the following installed locally:

- [Xcode](https://developer.apple.com/xcode/)
- [Homebrew](https://brew.sh/)
- [Ruby](https://www.ruby-lang.org/en/) (via rbenv or rvm recommended)
- [Bundler](https://bundler.io/)
- [Fastlane](https://fastlane.tools/)

```bash
brew install rbenv
rbenv install 3.1.2
rbenv global 3.1.2

gem install bundler
gem install fastlane
```

---

### 2. Gemfile Configuration

The `Gemfile` ensures consistent dependencies across environments:

```ruby
source "https://rubygems.org"

gem "fastlane"
gem "abbrev"  # Required dependency for Fastlane

plugins_path = File.join(File.dirname(__FILE__), 'fastlane', 'Pluginfile')
eval_gemfile(plugins_path) if File.exist?(plugins_path)
```

Install dependencies:

```bash
bundle install
```

---

### 3. Fastlane Setup

Fastlane is used for automation of testing and builds.

**Fastfile:**

```ruby
app_identifier("SchemaApp.Production") # The bundle identifier of your app
apple_id("YOUR-EMAIL")       # Your Apple ID

team_id("ID") # Developer Portal Team ID
# itc_team_id("123456789") # App Store Connect Team ID (optional)

default_platform(:ios)

platform :ios do
  before_all do
    setup_circle_ci
  end

  desc "Run Unit Tests"
  lane :test do
    run_tests(
      project: "SchemaDemo.xcodeproj",
      scheme: "Production",
      devices: ["iPhone 16 Pro"],
      clean: true,
      output_directory: "./test_results",
      output_types: "html,junit",
      output_files: "test_results.html,test_results.junit",
      buildlog_path: "./build_logs",
      verbose: true
    )
  end
end
```

Run unit tests locally with:

```bash
bundle exec fastlane test
```

---

### 4. GitHub Actions CI Workflow

The CI workflow is defined in **`.github/workflows/ios-ci.yml`**:

```yaml
name: iOS CI

on:
  push:
    branches: [ main, development ]
  pull_request:
    branches: [ main, development ]

jobs:
  test:
    name: Run Unit Tests
    runs-on: macos-latest
    
    steps:
    - name: Checkout code
      uses: actions/checkout@v4

    - name: Select Xcode version
      run: sudo xcode-select -switch /Applications/Xcode_16.app

    - name: Set up Ruby
      uses: ruby/setup-ruby@v1
      with:
        ruby-version: 3.1.2
        bundler-cache: true

    - name: Install Fastlane
      run: |
        gem install fastlane
        bundle install

    - name: Run Unit Tests
      run: bundle exec fastlane test
```

This workflow runs on **push** and **pull request** events for the `main` and `development` branches.  
It checks out the code, selects the Xcode version, sets up Ruby, installs Fastlane, and runs unit tests.

---

## 📊 Output

- **Test results**: saved in `./test_results`
- **Build logs**: saved in `./build_logs`
- **Reports**: HTML & JUnit format for CI/CD integration

---

## 📖 References

- [Fastlane Documentation](https://docs.fastlane.tools)
- [GitHub Actions for iOS](https://docs.github.com/en/actions/automating-builds-and-tests/building-and-testing-ios-apps)
- [Bundler Docs](https://bundler.io/)

---
