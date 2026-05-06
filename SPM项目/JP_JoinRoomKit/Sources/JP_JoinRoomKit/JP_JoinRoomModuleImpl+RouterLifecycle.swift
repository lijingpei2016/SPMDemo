//
//  JP_JoinRoomModuleImpl+RouterLifecycle.swift
//  JP_JoinRoomKit（Swift 壳：路由生命周期，依赖 JPRouterKit）
//

import UIKit
import JPRouterKit
import JP_JoinRoomKitObjC

extension JP_JoinRoomModuleImpl: JP_ModuleViewControllerLifecycleProtocol {

    public func jp_module(_ viewController: UIViewController, viewWillAppear animated: Bool) {
        print("👋 [JP_JoinRoom] jp_module viewWillAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidAppear animated: Bool) {
        print("👋 [JP_JoinRoom] jp_module viewDidAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewWillDisappear animated: Bool) {
        print("👋 [JP_JoinRoom] jp_module viewWillDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidDisappear animated: Bool) {
        print("👋 [JP_JoinRoom] jp_module viewDidDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }
}
