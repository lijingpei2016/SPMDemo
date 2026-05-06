// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "JP_ChatKit",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "JP_ChatKit",
            targets: ["JP_ChatKit"]),
    ],
    dependencies: [
        .package(path: "../SPMDemo1/JPRouter"),
    ],
    targets: [
        .target(
            name: "JP_ChatKit",
            dependencies: [
                .product(name: "JPRouterKit", package: "JPRouter"),
            ],
            path: "Sources/JP_ChatKit",
            swiftSettings: [
                .swiftLanguageMode(.v5),
            ]),
    ]
)
