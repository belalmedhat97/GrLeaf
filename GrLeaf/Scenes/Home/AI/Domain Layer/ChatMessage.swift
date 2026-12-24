//
//  ChatMessage.swift
//  GrLeaf
//
//  Created by belal medhat on 21/12/2026.
//

import Foundation
import ImageIO
enum MessageSender: Sendable {
    case user
    case assistant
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
    let image: CGImage
    let orientation: CGImagePropertyOrientation
}

