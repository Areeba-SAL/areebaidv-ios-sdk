// swift-tools-version: 6.1
import PackageDescription

let checksumForAreebaIDV = "2e421258f08e6689b009fa7aa40fc3872c6fb6d654d7d3eb41e523fdfb5f8b87"

let idwiseSDKVersion = "7.2.2"


let package = Package(
    name: "AreebaIDVSDK",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "AreebaIDVSDK",
            targets: [ "AreebaIDVSDK"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/idwise/idwise-ios-sdk.git",exact:"7.2.2")
    ],
    targets: [
        .binaryTarget(
                   name: "AreebaIDV",
                   url: "https://github.com/Areeba-SAL/areebaidv-ios-sdk/releases/download/1.2.0/AreebaIDV.xcframework.zip",
                   checksum: checksumForAreebaIDV
               ),
        .target(
                   name: "AreebaIDVSDK",
                   dependencies: [
                       "AreebaIDV", // Binary Target
                       .product(name: "IDWise", package: "idwise-ios-sdk")
                       
                   ],
                   path: "Sources/AreebaIDVSDK"
               )
    ]
        
)
