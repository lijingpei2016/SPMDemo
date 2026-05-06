//
//  JP_MicModuleImpl.swift
//  自参考工程 JP_Mic 迁入
//

import UIKit
import JPRouterKit

public class JP_MicModuleImpl: NSObject, @unchecked Sendable {

    private weak var micViewController: JP_MicViewController?
    private var pendingOnOccupiedMicTapped: ((Int, String, String?) -> Void)?
    private var pendingOnVacantMicTapped: ((Int) -> Void)?
}

extension JP_MicModuleImpl: JP_MicModuleProtocol {

    public var onOccupiedMicTapped: ((Int, String, String?) -> Void)? {
        get { micViewController?.onOccupiedMicTapped ?? pendingOnOccupiedMicTapped }
        set {
            pendingOnOccupiedMicTapped = newValue
            micViewController?.onOccupiedMicTapped = newValue
        }
    }

    public var onVacantMicTapped: ((Int) -> Void)? {
        get { micViewController?.onVacantMicTapped ?? pendingOnVacantMicTapped }
        set {
            pendingOnVacantMicTapped = newValue
            micViewController?.onVacantMicTapped = newValue
        }
    }

    public func getMicViewController(frame: CGRect) -> UIViewController {
        if let existing = micViewController {
            existing.view.frame = frame
            return existing
        }
        let vc = JP_MicViewController()
        vc.view.frame = frame
        vc.onOccupiedMicTapped = pendingOnOccupiedMicTapped
        vc.onVacantMicTapped = pendingOnVacantMicTapped
        micViewController = vc
        return vc
    }

    public func updateMic(micNumber: Int, avatarURL: String?, nickname: String?, isOnMic: Bool) {
        micViewController?.updateMic(micNumber: micNumber, avatarURL: avatarURL, nickname: nickname, isOnMic: isOnMic)
    }
}

extension JP_MicModuleImpl: JP_ModuleViewControllerLifecycleProtocol {

    public func jp_module(_ viewController: UIViewController, viewWillAppear animated: Bool) {
        print("🎙️ [JP_Mic] jp_module viewWillAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidAppear animated: Bool) {
        print("🎙️ [JP_Mic] jp_module viewDidAppear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewWillDisappear animated: Bool) {
        print("🎙️ [JP_Mic] jp_module viewWillDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }

    public func jp_module(_ viewController: UIViewController, viewDidDisappear animated: Bool) {
        print("🎙️ [JP_Mic] jp_module viewDidDisappear hostVC=\(type(of: viewController)) animated=\(animated)")
    }
}
