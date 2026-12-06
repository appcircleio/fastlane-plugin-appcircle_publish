lib = File.expand_path("lib", __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'fastlane/plugin/appcircle_publish/version'

Gem::Specification.new do |spec|
  spec.name          = 'fastlane-plugin-appcircle_publish'
  spec.version       = Fastlane::AppcirclePublish::VERSION
  spec.author        = 'appcircleio'
  spec.email         = 'cloud@appcircle.io'

  spec.summary       = 'Upload iOS and Android builds from CI/CD and publish to the App Store, TestFlight, Google Play, AppGallery and Intune.'
  spec.description   = 'Upload iOS and Android builds from your CI/CD pipeline to Appcircle Publish to Stores and publish them to the App Store, TestFlight, Google Play, Huawei AppGallery and Microsoft Intune.'
  spec.homepage      = "https://github.com/appcircleio/fastlane-plugin-appcircle_publish"
  spec.license       = "MIT"

  spec.files         = Dir["lib/**/*"] + %w(README.md LICENSE)
  spec.require_paths = ['lib']
  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.required_ruby_version = '>= 2.6'

  # Don't add a dependency to fastlane or fastlane_re
  # since this would cause a circular dependency

  # spec.add_dependency 'your-dependency', '~> 1.0.0'
  spec.add_dependency("rest-client")
end
