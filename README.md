# Bidon BidMachine Adapter

This is the BidMachine adapter for the Bidon iOS SDK.

## Version Information

- **Adapter Version**: 0.11.0.3.5.0
- **Bidon SDK Version**: 0.11.0
- **BidMachine SDK Version**: 3.5.0
- **Minimum iOS Version**: 13.0

## Installation

### CocoaPods

Add the following to your `Podfile`:


### Swift Package Manager

Add the following dependency to your `Package.swift`:


## Usage

### Initialization


### Configuration Parameters

The BidMachine adapter accepts the following parameters:

- `source_id` (required): Your BidMachine source ID
- `price_floor` (optional): Minimum price floor for ad requests

Example configuration:


## Supported Ad Formats

- Banner (320x50, 728x90, 300x250)
- Interstitial
- Rewarded

## Privacy Compliance

The adapter supports GDPR, CCPA, and COPPA regulations through the Bidon SDK's privacy API.

## Changelog

### Version 0.11.0.3.5.0
- Updated BidMachine SDK to version 3.5.0
- Updated Bidon SDK to version 0.11.0
- Improved error handling
- Updated API calls to match BidMachine SDK 3.5.0

## License

Apache License 2.0

## Support

For issues and questions, please visit:
- [Bidon Documentation](https://docs.bidon.org)
- [BidMachine Documentation](https://docs.bidmachine.io)
