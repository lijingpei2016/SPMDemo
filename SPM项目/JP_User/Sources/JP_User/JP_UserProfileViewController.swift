//
//  JP_UserProfileViewController.swift
//  自参考工程 JP_User 迁入
//

import UIKit

public final class JP_UserProfileViewController: UIViewController {

    private let displayNickname: String
    private let avatarURLString: String?
    private let micNumber: Int?

    private var avatarTask: URLSessionDataTask?

    private lazy var avatarView: UIImageView = {
        let v = UIImageView()
        v.translatesAutoresizingMaskIntoConstraints = false
        v.backgroundColor = UIColor.lightGray.withAlphaComponent(0.25)
        v.contentMode = .scaleAspectFill
        v.layer.cornerRadius = 48
        v.layer.masksToBounds = true
        return v
    }()

    private lazy var nameLabel: UILabel = {
        let l = UILabel()
        l.translatesAutoresizingMaskIntoConstraints = false
        l.font = .systemFont(ofSize: 20, weight: .semibold)
        l.textAlignment = .center
        l.numberOfLines = 0
        return l
    }()

    private lazy var metaLabel: UILabel = {
        let l = UILabel()
        l.translatesAutoresizingMaskIntoConstraints = false
        l.font = .systemFont(ofSize: 15)
        l.textColor = .black
        l.textAlignment = .center
        l.numberOfLines = 0
        return l
    }()

    public init(nickname: String, avatarURL: String?, micNumber: Int?) {
        self.displayNickname = nickname
        self.avatarURLString = avatarURL
        self.micNumber = micNumber
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        avatarTask?.cancel()
    }

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "个人信息"

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "返回",
            style: .plain,
            target: self,
            action: #selector(tapBack)
        )

        nameLabel.text = displayNickname
        if let m = micNumber {
            metaLabel.text = "来自 \(m) 号麦"
        } else {
            metaLabel.text = nil
        }

        view.addSubview(avatarView)
        view.addSubview(nameLabel)
        view.addSubview(metaLabel)

        if #available(iOS 11.0, *) {
            NSLayoutConstraint.activate([
                avatarView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
                avatarView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                avatarView.widthAnchor.constraint(equalToConstant: 96),
                avatarView.heightAnchor.constraint(equalToConstant: 96),

                nameLabel.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 20),
                nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
                nameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

                metaLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
                metaLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
                metaLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            ])
        }

        loadAvatarIfNeeded()
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // 自定义 leftBarButtonItem 后，系统侧滑返回常被关掉；由本类暂任 delegate 以在 push 栈里恢复边缘滑动
        navigationController?.interactivePopGestureRecognizer?.delegate = self
    }

    public override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if navigationController?.interactivePopGestureRecognizer?.delegate === self {
            navigationController?.interactivePopGestureRecognizer?.delegate = nil
        }
    }

    @objc private func tapBack() {
        if let nav = navigationController {
            if nav.viewControllers.count > 1 {
                nav.popViewController(animated: true)
            } else {
                nav.dismiss(animated: true)
            }
        } else {
            dismiss(animated: true)
        }
    }

    private func loadAvatarIfNeeded() {
        avatarTask?.cancel()
        guard let raw = avatarURLString?.trimmingCharacters(in: .whitespacesAndNewlines), !raw.isEmpty,
              let url = URL(string: raw) else { return }
        let expected = raw
        avatarTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let self, let data, let img = UIImage(data: data) else { return }
            DispatchQueue.main.async { [weak self] in
                guard let self, self.avatarURLString == expected else { return }
                self.avatarView.image = img
            }
        }
        avatarTask?.resume()
    }
}

extension JP_UserProfileViewController: UIGestureRecognizerDelegate {

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard gestureRecognizer === navigationController?.interactivePopGestureRecognizer else {
            return true
        }
        return (navigationController?.viewControllers.count ?? 0) > 1
    }
}
