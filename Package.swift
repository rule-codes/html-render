// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "html-render",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "HTML Rendering Core", targets: ["HTML Rendering Core"]),
        .library(name: "HTML Attributes Rendering", targets: ["HTML Attributes Rendering"]),
        .library(name: "HTML Elements Rendering", targets: ["HTML Elements Rendering"]),
        .library(name: "HTML Rendering", targets: ["HTML Rendering"]),
        .library(
            name: "HTML Rendering Core Test Support",
            targets: ["HTML Rendering Core Test Support"]
        ),

    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/optic", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-dom", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-wai-aria", branch: "main"),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main", traits: ["Byte"]),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main", traits: ["Coder", "Parser", "Serializer"]),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/dictionary",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership-shared",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/hash-table",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/buffer-linear",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ietf-rfc-5646",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/async",
            branch: "main", traits: ["Deque"]
        ),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer-ring", branch: "main"),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Lock", "Map", "Shared", "Cursor"]),
        .package(url: "https://github.com/rule-codes/memory-allocation", branch: "main"),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/store", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Carrier", "Map"]),
        .package(url: "https://github.com/rule-codes/ratio", branch: "main", traits: ["Bit", "Ordinal", "Difference"]),
        .package(url: "https://github.com/rule-codes/span", branch: "main", traits: ["Iterator"]),
        .package(url: "https://github.com/rule-codes/finite", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/affine", branch: "main", traits: ["Tagged", "Vector"]),
    ],
    targets: [

        .target(
            name: "HTML Rendering Core",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Renderer", package: "renderer"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "W3C CSS Shared", package: "w3c-css"),
                .product(name: "W3C CSS MediaQueries", package: "w3c-css"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "WHATWG HTML Forms", package: "whatwg-html"),
                .product(name: "Dictionary", package: "dictionary"),
                .product(
                    name: "Dictionary Ordered",
                    package: "dictionary"
                ),
                .product(name: "Ownership Shared Primitive", package: "ownership-shared"),
                .product(name: "Hash Indexed Primitive", package: "hash-table"),
                .product(name: "Hash Table Primitive", package: "hash-table"),
                .product(name: "Buffer Linear Primitive", package: "buffer-linear"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Async Channel", package: "async"),
                .product(name: "Async Primitive", package: "async"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Buffer Linear Bounded Primitive", package: "buffer-linear"),
                .product(name: "Buffer Ring Primitive", package: "buffer-ring"),
                .product(name: "Memory Allocator Pool", package: "memory-allocation"),
                .product(name: "Memory Pool", package: "memory-allocation"),
                .product(name: "Memory Allocator", package: "memory-allocation"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
                .product(name: "Store", package: "store"),
                .product(name: "Optic", package: "optic"),
                .product(name: "WHATWG DOM", package: "whatwg-dom"),
                .product(name: "W3C WAI-ARIA", package: "w3c-wai-aria"),
            ]
        ),

        .target(
            name: "HTML Attributes Rendering",
            dependencies: [
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "WHATWG HTML Forms", package: "whatwg-html"),
                .target(name: "HTML Rendering Core"),
                .product(name: "WHATWG HTML Attributes", package: "whatwg-html"),
                .product(name: "WHATWG HTML Metadata", package: "whatwg-html"),
                .product(name: "RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),

        .target(
            name: "HTML Elements Rendering",
            dependencies: [
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "WHATWG HTML Forms", package: "whatwg-html"),
                .target(name: "HTML Attributes Rendering"),
                .product(name: "WHATWG HTML Elements", package: "whatwg-html"),
                .product(name: "RFC 8259", package: "ietf-rfc-8259"),
            ]
        ),

        .target(
            name: "HTML Rendering",
            dependencies: [
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "WHATWG HTML Forms", package: "whatwg-html"),
                .target(name: "HTML Attributes Rendering"),
                .target(name: "HTML Elements Rendering"),
            ]
        ),

        .target(
            name: "HTML Rendering Core Test Support",
            dependencies: [
                .target(name: "HTML Rendering Core"),
                .product(name: "W3C CSS Shared", package: "w3c-css"),
            ],
            path: "Tests/Support"
        ),

        .testTarget(
            name: "HTML Rendering Core Tests",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .target(name: "HTML Rendering Core"),
                .target(name: "HTML Rendering"),
                .target(name: "HTML Rendering Core Test Support"),
                .product(name: "RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "W3C CSS MediaQueries", package: "w3c-css"),
            ],
            path: "Tests/HTML Rendering Core Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
