// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "swift-penpot-api",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "PenpotAPI", targets: ["PenpotAPI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/mattt/swift-yyjson", from: "0.6.1"),
        .package(url: "https://github.com/pointfreeco/swift-custom-dump", from: "1.7.3"),
    ],
    targets: [
        .target(
            name: "PenpotAPI",
            dependencies: [
                .product(name: "YYJSON", package: "swift-yyjson"),
            ]
        ),
        .testTarget(
            name: "PenpotAPITests",
            dependencies: [
                "PenpotAPI",
                .product(name: "YYJSON", package: "swift-yyjson"),
                .product(name: "CustomDump", package: "swift-custom-dump"),
            ],
            exclude: ["README.md"],
            resources: [
                .copy("Fixtures/"),
            ]
        ),
    ]
)
