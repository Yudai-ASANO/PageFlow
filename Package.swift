// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "PageFlow",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "PageFlow",
            targets: ["PageFlow"]
        ),
    ],
    targets: [
        .target(
            name: "PageFlow",
        ),
        .testTarget(
            name: "PageFlowTests",
            dependencies: ["PageFlow"]
        ),
    ]
)
