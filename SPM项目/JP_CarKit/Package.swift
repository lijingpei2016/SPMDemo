// swift-tools-version: 6.1
//
// 与 JP_JoinRoomKit 相同策略：纯 OC + Swift 壳（避免单 target 混编 unsupported）；详见 SPM学习Claude.md「典型坑」。

import PackageDescription

let package = Package(
    name: "JP_CarKit", //www
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "JP_CarKit",
            targets: ["JP_CarKitObjC", "JP_CarKit"]),
    ],
    dependencies: [
        .package(path: "../SPMDemo1/JPRouter"),
    ],
    targets: [
        .target(
            name: "JP_CarKitObjC",
            path: "Sources/JP_CarKitObjC",
            publicHeadersPath: "include"),
        .target(
            name: "JP_CarKit",
            dependencies: [
                "JP_CarKitObjC",
                .product(name: "JPRouterKit", package: "JPRouter"),
            ],
            path: "Sources/JP_CarKit",
            swiftSettings: [
                .swiftLanguageMode(.v5),
            ]),
    ]
)
