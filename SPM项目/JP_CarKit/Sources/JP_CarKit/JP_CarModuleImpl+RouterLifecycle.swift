//
//  JP_CarModuleImpl+RouterLifecycle.swift
//  JP_CarKit（Swift 壳：路由生命周期）
//

import UIKit
import JPRouterKit
import JP_CarKitObjC

extension JP_CarModuleImpl: JP_ModuleViewControllerLifecycleProtocol {

    public func jp_module(_ viewController: UIViewController, viewWillAppear animated: Bool) {
        print("🚗 [JP_Car] jp_module viewWillAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidAppear animated: Bool) {
        print("🚗 [JP_Car] jp_module viewDidAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewWillDisappear animated: Bool) {
        print("🚗 [JP_Car] jp_module viewWillDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidDisappear animated: Bool) {
        print("🚗 [JP_Car] jp_module viewDidDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }
}
