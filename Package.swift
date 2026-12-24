// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-9204",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 9204", targets: ["IETF RFC 9204"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9114", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 9204",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 9114", package: "ietf-rfc-9114"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 9204 Tests",
            dependencies: [
                .target(name: "IETF RFC 9204"),
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 9114", package: "ietf-rfc-9114"),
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
