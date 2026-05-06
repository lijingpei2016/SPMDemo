//
//  JP_MicViewController.swift
//  自参考工程 JP_Mic 迁入
//

import UIKit

final class JP_MicViewController: UIViewController {

    private var micModels: [JP_MicModel] = []
    private var micItemViews: [JP_MicItemView] = []

    /// 已占用麦位被点击：麦位号、昵称、头像 URL
    var onOccupiedMicTapped: ((Int, String, String?) -> Void)?

    /// 空闲麦位被点击：麦位号（1…9）
    var onVacantMicTapped: ((Int) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.clipsToBounds = true
        setupMicModels()
        setupUI()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if !micItemViews.isEmpty {
            relayoutMicItemViews()
        }
    }

    private func setupMicModels() {
        for i in 1...9 {
            micModels.append(JP_MicModel(micNumber: i))
        }
    }

    private func setupUI() {
        guard micItemViews.isEmpty else { return }

        for i in 0..<9 {
            let micView = JP_MicItemView(micModel: micModels[i])
            let seatIndex = i
            micView.onOccupiedMicTapped = { [weak self] in
                guard let self else { return }
                let m = self.micModels[seatIndex]
                guard m.isOccupied, let nick = m.nickname, !nick.isEmpty else { return }
                self.onOccupiedMicTapped?(m.micNumber, nick, m.avatarURL)
            }
            micView.onVacantMicTapped = { [weak self] in
                guard let self else { return }
                let m = self.micModels[seatIndex]
                guard !m.isOccupied else { return }
                self.onVacantMicTapped?(m.micNumber)
            }
            view.addSubview(micView)
            micItemViews.append(micView)
        }
        relayoutMicItemViews()
    }

    private func relayoutMicItemViews() {
        let itemWidth: CGFloat = 60
        let itemHeight: CGFloat = 75
        let w = max(view.bounds.width, 1)
        let H = max(view.bounds.height, 1)

        let rowContentWidth = itemWidth * 4
        let minHSpacing: CGFloat = 8
        let hSpacing = max((w - rowContentWidth) / 3, minHSpacing)
        let secondRowStartX = max((w - (rowContentWidth + hSpacing * 3)) / 2, 0)

        let contentHeight = itemHeight * 3
        let slack = H - contentHeight
        let top: CGFloat
        let bottom: CGFloat
        let rowGap: CGFloat
        if slack <= 0 {
            top = 2
            bottom = 2
            rowGap = 2
        } else if slack < 36 {
            top = max(slack * 0.22, 2)
            bottom = max(slack * 0.22, 2)
            rowGap = max((slack - top - bottom) / 2, 2)
        } else {
            top = min(16, slack * 0.2)
            bottom = min(16, slack * 0.2)
            rowGap = (slack - top - bottom) / 2
        }

        let firstRowY = top
        micItemViews[0].frame = CGRect(x: (w - itemWidth) / 2, y: firstRowY, width: itemWidth, height: itemHeight)

        let secondRowY = firstRowY + itemHeight + rowGap
        for i in 0..<4 {
            micItemViews[i + 1].frame = CGRect(x: secondRowStartX + CGFloat(i) * (itemWidth + hSpacing), y: secondRowY, width: itemWidth, height: itemHeight)
        }

        let thirdRowY = secondRowY + itemHeight + rowGap
        for i in 0..<4 {
            micItemViews[i + 5].frame = CGRect(x: secondRowStartX + CGFloat(i) * (itemWidth + hSpacing), y: thirdRowY, width: itemWidth, height: itemHeight)
        }
    }

    func updateMic(micNumber: Int, avatarURL: String?, nickname: String?, isOnMic: Bool) {
        guard micNumber >= 1 && micNumber <= 9 else {
            print("⚠️ 麦位编号无效: \(micNumber)")
            return
        }

        let index = micNumber - 1
        let micModel = micModels[index]

        if isOnMic {
            if micModel.isOccupied {
                print("⚠️ \(micNumber)号麦位已被占用")
            } else {
                micItemViews[index].updateMicInfo(avatarURL: avatarURL, nickname: nickname, isOccupied: true)
                print("✅ \(nickname ?? "用户") 上了\(micNumber)号麦")
            }
        } else {
            if micModel.isOccupied {
                micItemViews[index].updateMicInfo(avatarURL: nil, nickname: nil, isOccupied: false)
                print("✅ \(micNumber)号麦位已清空")
            } else {
                print("⚠️ \(micNumber)号麦位无人")
            }
        }
    }
}
