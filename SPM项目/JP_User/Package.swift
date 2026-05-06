// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "JP_User",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "JP_User",
            targets: ["JP_User"]),
    ],
    dependencies: [
        .package(path: "../SPMDemo1/JPRouter"),
    ],
    targets: [
        .target(
            name: "JP_User",
            dependencies: [
                .product(name: "JPRouterKit", package: "JPRouter"),
            ],
            path: "Sources/JP_User",
            swiftSettings: [
                .swiftLanguageMode(.v5),
            ]),
    ]
)
