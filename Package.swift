// swift-tools-version: 6.1
import PackageDescription

let checksumForAreebaIDV = "f226c2f3d00d619ef209e7a9b7e10b617f798ceb8f04ed033c3a4e37c9d1bd84"

let idwiseSDKVersion = "6.9.7"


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
        .package(url: "https://github.com/idwise/idwise-ios-sdk.git",exact:"6.9.7")
    ],
    targets: [
        .binaryTarget(
                   name: "AreebaIDV",
                   url: "https://github.com/Areeba-SAL/areebaidv-ios-sdk/releases/download/1.1.0/AreebaIDV.xcframework.zip",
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
