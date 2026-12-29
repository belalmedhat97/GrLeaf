//
//  ChatMessage.swift
//  GrLeaf
//
//  Created by belal medhat on 21/12/2026.
//

import Foundation

enum MessageSender: Sendable {
    case user
    case assistant
}

enum ChatPhotoOrientation: Sendable {
    case up
    case upMirrored
    case down
    case downMirrored
    case left
    case leftMirrored
    case right
    case rightMirrored
}

nonisolated struct ChatMessage: Identifiable, Sendable {
    let id = UUID()
    let text: String
    let photo: ChatPhoto?
    let role: MessageSender

    init(text: String, photo: ChatPhoto? = nil, role: MessageSender) {
        self.text = text
        self.photo = photo
        self.role = role
    }
}

nonisolated struct ChatPhoto: Sendable {
    let data: Data
    let orientation: ChatPhotoOrientation
}
