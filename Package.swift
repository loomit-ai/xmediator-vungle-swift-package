// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorVungle",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorVungle", targets: ["XMediatorVungleTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git", exact: "7.8.1"),
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", .upToNextMajor(from: "1.163.0")),
    ],
    targets: [
        .target(
            name: "XMediatorVungleTarget",
            dependencies: [
                .target(name: "XMediatorVungle"),
                .product(name: "XMediator", package: "xmediator-swift-package"),
                .product(name: "VungleAdsSDK", package: "VungleAdsSDK-SwiftPackageManager"),
            ],
            path: "XMediatorVungleTarget",
            linkerSettings: []
        ),
        .binaryTarget(
            name: "XMediatorVungle",
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorVungle/XMediatorVungle-7.8.1.0.zip",
            checksum: "8682ca30645f63b39cd086c664cdbc4b499d8f4e3f65d1c22d1a7b64b42f6c74"
        ),
    ]
)
