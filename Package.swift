// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "AtlifyKit",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(
            name: "AtlifyKit",
            targets: ["AtlifyKit"]
        ),
    ],
    targets: [
        .target(
            name: "AtlifyKit",
            path: "Sources/AtlifyKit"
        ),
        .testTarget(
            name: "AtlifyKitTests",
            dependencies: ["AtlifyKit"],
            path: "Tests/AtlifyKitTests"
        ),
    ]
)
