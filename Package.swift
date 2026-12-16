// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SwiftHT",
    platforms: [.macOS(.v14), .iOS(.v17), .visionOS(.v1), .tvOS(.v17), .watchOS(.v10)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SwiftHT",
            targets: ["SwiftHT"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SwiftHT"
        ),
        .testTarget(
            name: "SwiftHTTest",
            dependencies: ["SwiftHT"]
        ),
        .executableTarget(
            name: "SwiftHTEmbeddedSmoke",
            dependencies: ["SwiftHT"],
            path: "Tests/SwiftHTEmbeddedSmoke"
        ),
    ],
    swiftLanguageModes: [.v6]
)
