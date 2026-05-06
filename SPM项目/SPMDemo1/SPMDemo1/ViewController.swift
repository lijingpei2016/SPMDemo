//
//  ViewController.swift
//  SPMDemo1
//
//  宿主最小接入示例：本地 SPM 包（Router / Mic / Chat / User / Car / JoinRoom）注册、子 VC 嵌入与路由演示。
//

import UIKit
import JPRouterKit
import JP_MicKit
import JP_ChatKit
import JP_User
import JP_CarKit
import JP_JoinRoomKit

// MARK: - ViewController

/// 演示「组件化 + 路由」在 SPM 宿主中的接线方式；业务逻辑在各子包内，本类只做注册与布局。
final class ViewController: UIViewController {

    // MARK: 演示状态

    /// 本页通过点击空闲麦位模拟上麦时，记录的「麦位号 → 昵称」，用于避免重复占同一格。
    private var simulatedMicNicknamesBySeat: [Int: String] = [:]

    /// 麦位子控制器引用，用于在叠Subview 后把麦位视图重新置顶，避免被公屏等挡住点击。
    private weak var micDemoViewController: UIViewController?

    private struct DemoMicPersona {
        let nickname: String
        let avatarURL: String?
    }

    /// 点击空闲麦位时随机选用的演示昵称（头像 URL 可为 nil）。
    private let demoMicPersonas: [DemoMicPersona] = [
        DemoMicPersona(nickname: "路飞", avatarURL: nil),
        DemoMicPersona(nickname: "演示用户A", avatarURL: nil),
        DemoMicPersona(nickname: "演示用户B", avatarURL: nil),
    ]

    // MARK: 生命周期（转发给 Router，触发各模块 `jp_module` 生命周期日志）

    /// 搭建界面：注册模块、嵌入麦位/公屏/动画条、底部演示按钮。
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "SPMDemo1"
        view.backgroundColor = .systemBackground

        registerModules()
        embedMicAndChat()
        setupDemoButtons()
    }

    /// 将宿主可见性同步给已注册的、遵守 `JP_ModuleViewControllerLifecycleProtocol` 的模块。
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        JP_Router.shared.forwardViewControllerWillAppear(self, animated: animated)
    }

    /// 同上，对应 `viewDidAppear`。
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        JP_Router.shared.forwardViewControllerDidAppear(self, animated: animated)
    }

    /// 同上，对应 `viewWillDisappear`。
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        JP_Router.shared.forwardViewControllerWillDisappear(self, animated: animated)
    }

    /// 同上，对应 `viewDidDisappear`。
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        JP_Router.shared.forwardViewControllerDidDisappear(self, animated: animated)
    }

    // MARK: Router 与模块注册

    /// 注册用户 URL、向 `JP_Router` 注册各业务模块实现类，并调用 `setupAllModules()` 完成模块优先级初始化。
    private func registerModules() {
        JP_UserRouteRegistry.registerRoutes()

        JP_Router.shared.register(JP_MicModuleProtocol.self, module: JP_MicModuleImpl())
        JP_Router.shared.register(JP_ChatModuleProtocol.self, module: JP_ChatModuleImpl())
        JP_Router.shared.register(JP_CarModuleProtocol.self, module: JP_CarModuleImpl())
        JP_Router.shared.register(JP_JoinRoomModuleProtocol.self, module: JP_JoinRoomModuleImpl())

        JP_Router.shared.setupAllModules()
    }

    // MARK: 子控制器嵌入与回调

    /// 依次嵌入：麦位 → 公屏（图层在麦位之下，避免挡点击）→ 车/进房动画条；并绑定麦位点击与资料页路由。
    private func embedMicAndChat() {
        guard let micMod = JP_Router.shared.module(for: JP_MicModuleProtocol.self) else { return }

        let micFrame = CGRect(x: 0, y: 0, width: view.bounds.width, height: 240)
        let micVC = micMod.getMicViewController(frame: micFrame)
        micDemoViewController = micVC
        micVC.view.translatesAutoresizingMaskIntoConstraints = false
        addChild(micVC)
        view.addSubview(micVC.view)
        NSLayoutConstraint.activate([
            micVC.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            micVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            micVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            micVC.view.heightAnchor.constraint(equalToConstant: 240),
        ])
        micVC.didMove(toParent: self)

        micMod.onVacantMicTapped = { [weak self] seat in
            self?.handleVacantMicTapped(seat: seat)
        }

        micMod.onOccupiedMicTapped = { [weak self] seat, nickname, avatarURL in
            guard let self else { return }
            _ = JP_Router.shared.handle(
                JP_UserRoutes.profile,
                complexParams: [
                    JP_UserRouteParams.nickname: nickname,
                    JP_UserRouteParams.avatarURL: avatarURL,
                    JP_UserRouteParams.micNumber: seat,
                    JP_UserRouteParams.from: self,
                ],
                completion: { result in
                    if case let .failure(err) = result {
                        print("⚠️ [SPMDemo1] profile 路由失败: \(err)")
                    }
                }
            )
        }

        guard let chatMod = JP_Router.shared.module(for: JP_ChatModuleProtocol.self) else { return }
        let chatVC = chatMod.getChatViewController(frame: .zero)
        chatVC.view.translatesAutoresizingMaskIntoConstraints = false
        chatVC.view.backgroundColor = .black.withAlphaComponent(0.5)
        addChild(chatVC)
        // 公屏插在麦位视图「下方」的图层，避免后添加的子视图默认盖住麦位导致无法点击。
        view.insertSubview(chatVC.view, belowSubview: micVC.view)
        NSLayoutConstraint.activate([
            chatVC.view.topAnchor.constraint(equalTo: micVC.view.bottomAnchor, constant: 8),
            chatVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            chatVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            chatVC.view.heightAnchor.constraint(equalToConstant: 180),
        ])
        chatVC.didMove(toParent: self)

        embedAnimationOverlays(below: chatVC.view)

        if let micView = micDemoViewController?.view {
            view.bringSubviewToFront(micView)
        }
    }

    /// 用户点击**空闲**麦位：模拟上麦（`updateMic`）、公屏一条「上了 N 号麦」，并记入 `simulatedMicNicknamesBySeat`。
    /// - Parameter seat: 麦位号 1…9。
    private func handleVacantMicTapped(seat: Int) {
        let chat = JP_Router.shared.module(for: JP_ChatModuleProtocol.self)
        let micMod = JP_Router.shared.module(for: JP_MicModuleProtocol.self)
        guard simulatedMicNicknamesBySeat[seat] == nil else { return }

        let persona = demoMicPersonas.randomElement()!
        let nickname = persona.nickname
        micMod?.updateMic(micNumber: seat, avatarURL: persona.avatarURL, nickname: nickname, isOnMic: true)
        simulatedMicNicknamesBySeat[seat] = nickname
        chat?.sendMessage(nickname: nickname, content: "上了\(seat)号麦")
    }

    /// 嵌入 **Car / JoinRoom** 的 OC 动画容器子控制器，布局在公屏下方；与参考工程 `JP_RoomTestViewController` 中 overlay 思路一致。
    /// - Parameter anchorView: 公屏根视图，用于约束「动画条」的垂直位置。
    private func embedAnimationOverlays(below anchorView: UIView) {
        guard let carMod = JP_Router.shared.module(for: JP_CarModuleProtocol.self),
              let joinMod = JP_Router.shared.module(for: JP_JoinRoomModuleProtocol.self),
              let carVC = carMod.animationViewController(withFrame: .zero),
              let joinVC = joinMod.animationViewController(withFrame: .zero) else { return }

        carVC.view.translatesAutoresizingMaskIntoConstraints = false
        carVC.view.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.12)
        addChild(carVC)
        view.addSubview(carVC.view)

        joinVC.view.translatesAutoresizingMaskIntoConstraints = false
        joinVC.view.backgroundColor = UIColor.systemCyan.withAlphaComponent(0.12)
        addChild(joinVC)
        view.addSubview(joinVC.view)

        NSLayoutConstraint.activate([
            carVC.view.topAnchor.constraint(equalTo: anchorView.bottomAnchor, constant: 8),
            carVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            carVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            carVC.view.heightAnchor.constraint(equalToConstant: 56),

            joinVC.view.topAnchor.constraint(equalTo: carVC.view.bottomAnchor, constant: 6),
            joinVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            joinVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            joinVC.view.heightAnchor.constraint(equalToConstant: 56),
        ])
        carVC.didMove(toParent: self)
        joinVC.didMove(toParent: self)
    }

    // MARK: 底部演示按钮

    /// 在 safeArea 底部添加竖直 `UIStackView`：公屏测试、车动画、进房动画；并置于最前以免被遮挡。
    private func setupDemoButtons() {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        stack.addArrangedSubview(makeButton(title: "发一条公屏", action: #selector(tapSendChat)))
        stack.addArrangedSubview(makeButton(title: "车动画（OC）", action: #selector(tapCarAnimation)))
        stack.addArrangedSubview(makeButton(title: "进房动画（OC）", action: #selector(tapJoinAnimation)))

        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12),
        ])
        view.bringSubviewToFront(stack)
    }

    /// 工厂方法：创建带标题与 `touchUpInside` 事件的系统按钮。
    private func makeButton(title: String, action: Selector) -> UIButton {
        let b = UIButton(type: .system)
        b.setTitle(title, for: .normal)
        b.addTarget(self, action: action, for: .touchUpInside)
        return b
    }

    // MARK: 演示按钮事件（@objc）

    /// 「发一条公屏」：以宿主昵称向 `JP_ChatModuleProtocol` 注入一条测试公屏。
    @objc private func tapSendChat() {
        guard let chat = JP_Router.shared.module(for: JP_ChatModuleProtocol.self) else { return }
        chat.sendMessage(nickname: "宿主", content: "公屏测试 \(Int(Date().timeIntervalSince1970) % 1000)")
    }

    /// 「车动画」：调用 Car 模块 OC 实现的 `playAnimation`。
    @objc private func tapCarAnimation() {
        guard let mod = JP_Router.shared.module(for: JP_CarModuleProtocol.self) else { return }
        mod.playAnimation(withUsername: "车友Demo", duration: 1.2, completion: nil)
    }

    /// 「进房动画」：调用 JoinRoom 模块 OC 实现的 `playAnimation`。
    @objc private func tapJoinAnimation() {
        guard let mod = JP_Router.shared.module(for: JP_JoinRoomModuleProtocol.self) else { return }
        mod.playAnimation(withUsername: "进房Demo", duration: 1.2, completion: nil)
    }
}
