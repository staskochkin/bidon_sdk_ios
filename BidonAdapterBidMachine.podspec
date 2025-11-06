Pod::Spec.new do |spec|
  spec.name         = "BidonAdapterBidMachine"
  spec.version      = "0.11.0.3.5.0"
  spec.summary      = "Bidon Adapter for BidMachine SDK"
  spec.description  = "BidMachine adapter for Bidon iOS SDK"
  
  spec.homepage     = "https://bidon.org"
  spec.license      = { :type => "Apache-2.0", :file => "LICENSE" }
  spec.author       = { "Bidon" => "support@bidon.org" }
  
  spec.platform     = :ios, "13.0"
  spec.swift_version = "5.7"
  
  spec.source       = { :git => "https://github.com/bidon-io/bidon-sdk-ios.git", :tag => "#{spec.version}" }
  spec.source_files = "Sources/**/*.{swift,h,m}"
  
  spec.dependency "Bidon", "0.11.0"
  spec.dependency "BidMachine", "3.5.0"
  
  spec.static_framework = true
end
