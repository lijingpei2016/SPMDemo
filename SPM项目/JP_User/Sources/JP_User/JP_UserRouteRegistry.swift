//
//  JP_UserRouteRegistry.swift
//  自参考工程 JP_User 迁入；依赖 SPM 模块 JPRouterKit（原 CocoaPods `JP_Router`）。
//

import UIKit
import JPRouterKit

public enum JP_UserRouteRegistry {

    /// 向 `JP_Router` 注册用户相关 URL
    public static func registerRoutes() {
        JP_Router.shared.bind(JP_UserRoutes.profile) { params in
            guard let from = params[JP_UserRouteParams.from] as? UIViewController else {
                print("⚠️ JP_User: 路由缺少 from 或类型不是 UIViewController")
                return nil
            }

            let nickname = (params[JP_UserRouteParams.nickname] as? String) ?? ""
            let avatarURL = params[JP_UserRouteParams.avatarURL] as? String
            let micNumber = params[JP_UserRouteParams.micNumber] as? Int

            let profileVC = JP_UserProfileViewController(nickname: nickname, avatarURL: avatarURL, micNumber: micNumber)

            DispatchQueue.main.async {
                if let nav = from.navigationController {
                    nav.pushViewController(profileVC, animated: true)
                } else {
                    let nav = UINavigationController(rootViewController: profileVC)
                    nav.modalPresentationStyle = .fullScreen
                    from.present(nav, animated: true)
                }
            }
            return nil
        }
    }
}
