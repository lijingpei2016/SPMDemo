//
//  JP_ChatModuleImpl.swift
//  自参考工程 JP_Chat 迁入
//

import UIKit
import JPRouterKit

public class JP_ChatModuleImpl: NSObject, @unchecked Sendable {

    private weak var chatViewController: JP_ChatViewController?
}

extension JP_ChatModuleImpl: JP_ChatModuleProtocol {

    public func getChatViewController(frame: CGRect) -> UIViewController {
        if let existing = chatViewController {
            existing.view.frame = frame
            return existing
        }
        let vc = JP_ChatViewController()
        vc.view.frame = frame
        chatViewController = vc
        return vc
    }

    public func sendMessage(nickname: String, content: String) {
        chatViewController?.addMessage(nickname: nickname, content: content)
    }
}

extension JP_ChatModuleImpl: JP_ModuleViewControllerLifecycleProtocol {

    public func jp_module(_ viewController: UIViewController, viewWillAppear animated: Bool) {
        print("💬 [JP_Chat] jp_module viewWillAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidAppear animated: Bool) {
        print("💬 [JP_Chat] jp_module viewDidAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewWillDisappear animated: Bool) {
        print("💬 [JP_Chat] jp_module viewWillDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidDisappear animated: Bool) {
        print("💬 [JP_Chat] jp_module viewDidDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }
}
