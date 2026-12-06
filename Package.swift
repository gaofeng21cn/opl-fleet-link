// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "opl-fleet-link",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "OPLFleetLinkMenuBar", targets: ["OPLFleetLinkMenuBar"])
    ],
    dependencies: [
        .package(url: "https://github.com/sparkle-project/Sparkle", from: "2.10.1"),
        .package(url: "https://github.com/gaofeng21cn/opl-menubar-kit", from: "0.8.0")
    ],
    targets: [
        .executableTarget(
            name: "OPLFleetLinkMenuBar",
            dependencies: [
                .product(name: "Sparkle", package: "Sparkle"),
                .product(name: "OPLMacMenuBarKit", package: "opl-menubar-kit"),
                .product(name: "OPLFleetBridgeKit", package: "opl-menubar-kit")
            ],
            path: "Sources/OPLFleetLinkMenuBar",
            linkerSettings: [
                .unsafeFlags(["-Xlinker", "-rpath", "-Xlinker", "@executable_path/../Frameworks"])
            ]
        ),
        .testTarget(
            name: "OPLFleetLinkMenuBarTests",
            dependencies: ["OPLFleetLinkMenuBar"],
            path: "Tests/OPLFleetLinkMenuBarTests"
        )
    ]
)
