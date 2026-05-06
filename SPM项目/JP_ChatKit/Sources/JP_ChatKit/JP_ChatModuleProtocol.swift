//
//  JP_ChatModuleProtocol.swift
//  自参考工程 JP_Chat 迁入；依赖 SPM 模块 JPRouterKit（原 CocoaPods `JP_Router`）。
//

import UIKit
import JPRouterKit

public protocol JP_ChatModuleProtocol: JP_BaseModuleProtocol {
    /// 获取聊天视图控制器（宿主需 `addChild` / `didMove(toParent:)` 嵌入）
    func getChatViewController(frame: CGRect) -> UIViewController

    /// 发送公屏消息
    func sendMessage(nickname: String, content: String)
}
