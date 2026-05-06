//
//  JP_MicModuleProtocol.swift
//  自参考工程 JP_Mic 迁入；依赖 SPM 模块 JPRouterKit（原 CocoaPods `JP_Router`）。
//

import UIKit
import JPRouterKit

public protocol JP_MicModuleProtocol: JP_BaseModuleProtocol {
    func getMicViewController(frame: CGRect) -> UIViewController
    func updateMic(micNumber: Int, avatarURL: String?, nickname: String?, isOnMic: Bool)

    /// 宿主注入：已占用麦位点击时回调（由宿主再走路由打开用户页等）
    var onOccupiedMicTapped: ((Int, String, String?) -> Void)? { get set }

    /// 宿主注入：空闲麦位点击（例如模拟上麦）
    var onVacantMicTapped: ((Int) -> Void)? { get set }
}
