//
//  JP_MicItemView.swift
//  自参考工程 JP_Mic 迁入
//

import UIKit

final class JP_MicItemView: UIView {

    private var micModel: JP_MicModel
    private var avatarDataTask: URLSessionDataTask?

    /// 仅在麦位已占用时由手势触发
    var onOccupiedMicTapped: (() -> Void)?

    /// 空闲麦位点击
    var onVacantMicTapped: (() -> Void)?

    private lazy var tapRecognizer: UITapGestureRecognizer = {
        let g = UITapGestureRecognizer(target: self, action: #selector(handleMicTap))
        return g
    }()

    private lazy var avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.backgroundColor = UIColor.lightGray.withAlphaComponent(0.3)
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 25
        imageView.layer.masksToBounds = true
        return imageView
    }()

    private lazy var nicknameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 12)
        label.textColor = .black
        return label
    }()

    init(micModel: JP_MicModel) {
        self.micModel = micModel
        super.init(frame: .zero)
        setupUI()
        updateUI()
        isUserInteractionEnabled = true
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        avatarDataTask?.cancel()
    }

    private func setupUI() {
        addSubview(avatarImageView)
        addSubview(nicknameLabel)

        avatarImageView.translatesAutoresizingMaskIntoConstraints = false
        nicknameLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            avatarImageView.topAnchor.constraint(equalTo: topAnchor),
            avatarImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            avatarImageView.widthAnchor.constraint(equalToConstant: 50),
            avatarImageView.heightAnchor.constraint(equalToConstant: 50),

            nicknameLabel.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 5),
            nicknameLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            nicknameLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            nicknameLabel.heightAnchor.constraint(equalToConstant: 20),
        ])

        addGestureRecognizer(tapRecognizer)
    }

    @objc private func handleMicTap() {
        if micModel.isOccupied {
            onOccupiedMicTapped?()
        } else {
            onVacantMicTapped?()
        }
    }

    private func updateUI() {
        if micModel.isOccupied {
            nicknameLabel.text = micModel.nickname
        } else {
            nicknameLabel.text = "\(micModel.micNumber)号麦"
        }
    }

    func updateMicInfo(avatarURL: String?, nickname: String?, isOccupied: Bool) {
        micModel.avatarURL = avatarURL
        micModel.nickname = nickname
        micModel.isOccupied = isOccupied
        isUserInteractionEnabled = true
        updateUI()
        reloadAvatarFromNetworkIfNeeded()
    }

    private func reloadAvatarFromNetworkIfNeeded() {
        avatarDataTask?.cancel()
        avatarDataTask = nil

        guard micModel.isOccupied,
              let raw = micModel.avatarURL?.trimmingCharacters(in: .whitespacesAndNewlines),
              !raw.isEmpty,
              let url = URL(string: raw) else {
            avatarImageView.image = nil
            return
        }

        let expectedURLString = raw
        avatarImageView.image = nil
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let self, let data, let image = UIImage(data: data) else { return }
            DispatchQueue.main.async {
                guard self.micModel.isOccupied, self.micModel.avatarURL == expectedURLString else { return }
                self.avatarImageView.image = image
            }
        }
        avatarDataTask = task
        task.resume()
    }
}
