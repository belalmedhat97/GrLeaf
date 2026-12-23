//
//  ChatMessageBubble.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public struct ChatMessageBubble: View {
    private let text: String
    private let photo: Image?
    private let isFromUser: Bool

    public init(text: String, photo: Image? = nil, isFromUser: Bool) {
        self.text = text
        self.photo = photo
        self.isFromUser = isFromUser
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let photo {
                photo
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 170)
                    .clipShape(.rect(cornerRadius: 12))
            }
            Text(text)
                .foregroundStyle(isFromUser ? Tokens.Colors.Texts.primary : Color.primary)
                .textSelection(.enabled)
        }
        .padding(12)
        .background(
            isFromUser ? Tokens.Colors.Backgrounds.extraLightGreen : Color.secondary.opacity(0.08),
            in: .rect(cornerRadius: 16)
        )
        .padding(isFromUser ? .leading : .trailing, 32)
        .frame(maxWidth: .infinity, alignment: isFromUser ? .trailing : .leading)
    }
}
