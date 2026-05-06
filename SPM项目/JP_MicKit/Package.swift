// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "JP_MicKit",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "JP_MicKit",
            targets: ["JP_MicKit"]),
    ],
    dependencies: [
        .package(path: "../SPMDemo1/JPRouter"),
    ],
    targets: [
        .target(
            name: "JP_MicKit",
            dependencies: [
                // 本地 path 依赖的包标识为 **文件夹名** `JPRouter`，与 `Package(name:)` 不必相同；product 仍为 **JPRouterKit**。
                .product(name: "JPRouterKit", package: "JPRouter"),
            ],
            path: "Sources/JP_MicKit",
            swiftSettings: [
                // UIKit 模块与参考 Pod 一致按 Swift 5 语义编译，避免 Swift 6 下 UIViewController 默认 MainActor 与路由协议非隔离冲突。
                .swiftLanguageMode(.v5),
            ]),
    ]
)
