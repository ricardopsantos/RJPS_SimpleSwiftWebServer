// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "SimpleWebServer",
    platforms: [
        .macOS(.v12)
    ],
    dependencies: [
        .package(url: "https://github.com/httpswift/swifter.git", from: "1.5.0")
    ],
    targets: [
        .executableTarget(
            name: "SimpleWebServer",
            dependencies: [
                .product(name: "Swifter", package: "swifter")
            ],
            resources: [
                .copy("Resources/storage.json"),
            ]
        )
    ]
)
