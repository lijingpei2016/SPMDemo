//
//  JP_MicModel.swift
//  自参考工程 JP_Mic 迁入
//

import Foundation

final class JP_MicModel {
    var micNumber: Int
    var avatarURL: String?
    var nickname: String?
    var isOccupied: Bool = false

    init(micNumber: Int) {
        self.micNumber = micNumber
    }
}
