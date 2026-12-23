// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "itu-t-e",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ITU T E", targets: ["ITU T E"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/itu-t", branch: "main")
    ],
    targets: [
        .target(
            name: "ITU T E",
            dependencies: [
                .product(name: "ITU T", package: "itu-t")
            ]
        ),
        .testTarget(
            name: "ITU T E Tests",
            dependencies: [.target(name: "ITU T E")]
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
