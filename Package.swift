// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorCompass",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorCompass",
            targets: ["CapgoCompassPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapgoCompassPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapgoCompassPlugin"),
        .testTarget(
            name: "CapgoCompassPluginTests",
            dependencies: ["CapgoCompassPlugin"],
            path: "ios/Tests/CapgoCompassPluginTests")
    ]
)
