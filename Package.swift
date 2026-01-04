// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FlexButton",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "FlexButton",
            targets: ["FlexButton"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "FlexButton",
            dependencies: []
        ),
        .testTarget(
            name: "FlexButtonTests",
            dependencies: ["FlexButton"]
        ),
    ]
)
