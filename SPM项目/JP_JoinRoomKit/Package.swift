// swift-tools-version: 6.1
//
// SwiftPM 单 target 内 Swift + OC 混编在部分 Xcode 下会报 unsupported；
// 拆成「纯 OC target + 仅 Swift 的壳 target」可保留参考工程里的 OC 实现。
// Swift 壳路径使用 **Sources/JP_JoinRoomKit/**（含 **JP_JoinRoomKit.swift**），与 Xcode 模板默认路径一致，避免旧构建图仍引用该文件路径时报错。

import PackageDescription

let package = Package(
    name: "JP_JoinRoomKit",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        // 同时列出 OC 与 Swift 两个 target，避免部分 Xcode 下 Swift 壳 target 无法 `import` 仅作依赖的 Clang 子模块（报 No such module）。
        .library(
            name: "JP_JoinRoomKit",
            targets: ["JP_JoinRoomKitObjC", "JP_JoinRoomKit"]),
    ],
    dependencies: [
        .package(path: "../SPMDemo1/JPRouter"),
    ],
    targets: [
        .target(
            name: "JP_JoinRoomKitObjC",
            path: "Sources/JP_JoinRoomKitObjC",
            // `include/module.modulemap` + `JP_JoinRoomKitObjC.h`：保证 Clang 模块名与 Swift 侧 `import JP_JoinRoomKitObjC` 一致（部分环境仅靠自动 modulemap 会报 No such module）。
            publicHeadersPath: "include"),
        .target(
            name: "JP_JoinRoomKit",
            dependencies: [
                "JP_JoinRoomKitObjC",
                .product(name: "JPRouterKit", package: "JPRouter"),
            ],
            path: "Sources/JP_JoinRoomKit",
            swiftSettings: [
                .swiftLanguageMode(.v5),
            ]),
    ]
)
