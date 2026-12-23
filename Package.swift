// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "trace",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Trace", targets: ["Trace"]),
        .library(name: "Trace Test Support", targets: ["Trace Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/context", branch: "main"),
        .package(url: "https://github.com/rule-codes/log", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
    ],
    targets: [
        .target(
            name: "Trace",
            dependencies: [
                .product(name: "Context", package: "context"),
                .product(name: "Log", package: "log"),
                .product(name: "Time", package: "time"),
            ]
        ),
        .target(
            name: "Trace Test Support",
            dependencies: [
                .target(name: "Trace")
            ]
        ),
        .testTarget(
            name: "Trace Tests",
            dependencies: [
                .target(name: "Trace"),
                .target(name: "Trace Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
