//
//  JP_ChatMessageModel.swift
//  自参考工程 JP_Chat 迁入
//

import Foundation

final class JP_ChatMessageModel {
    var nickname: String
    var content: String

    init(nickname: String, content: String) {
        self.nickname = nickname
        self.content = content
    }
}
