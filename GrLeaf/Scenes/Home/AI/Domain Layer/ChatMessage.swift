//
//  ChatMessage.swift
//  GrLeaf
//
//  Created by belal medhat on 21/12/2026.
//

import Foundation
import ImageIO

nonisolated struct ChatMessage: Identifiable, Sendable {
    enum Role: Sendable {
        case user
        case assistant
    }

    let id = UUID()
    let text: String
    let photo: ChatPhoto?
    let role: Role

    init(text: String, photo: ChatPhoto? = nil, role: Role) {
        self.text = text
        self.photo = photo
        self.role = role
    }
}

nonisolated struct ChatPhoto: Sendable {
    let image: CGImage
    let orientation: CGImagePropertyOrientation
}

