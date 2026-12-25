// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "apple-metal-shading-language",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Apple Metal Shading Language", targets: ["Apple Metal Shading Language"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/apple-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "Apple Metal Shading Language",
            dependencies: [
                .product(name: "Apple", package: "apple-publications"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "Apple Metal Shading Language Tests",
            dependencies: [
                .target(name: "Apple Metal Shading Language")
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
