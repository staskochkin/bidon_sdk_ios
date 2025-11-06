// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "BidonAdapterBidMachine",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "BidonAdapterBidMachine",
            targets: ["BidonAdapterBidMachine"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/bidon-io/bidon_sdk_ios.git", exact: "0.11.0"),
        .package(url: "https://github.com/bidmachine/BidMachine-iOS-SDK.git", exact: "3.5.0")
    ],
    targets: [
        .target(
            name: "BidonAdapterBidMachine",
            dependencies: [
                .product(name: "Bidon", package: "bidon_sdk_ios"),
                .product(name: "BidMachine", package: "BidMachine-iOS-SDK")
            ],
            path: "Sources"
        )
    ]
)
