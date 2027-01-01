// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "pair",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Pair", targets: ["Pair"]),
        .library(name: "Pair Test Support", targets: ["Pair Test Support"]),
    ],
    dependencies: [.package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main")],
    targets: [
        .target(
            name: "Pair",
            dependencies: [],
            path: "Sources/Pair"
        ),
        .target(
            name: "Pair Test Support",
            dependencies: [
                .target(name: "Pair")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Pair Tests",
            dependencies: [
                .target(name: "Pair"),
                .target(name: "Pair Test Support"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            path: "Tests/Pair Tests"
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
