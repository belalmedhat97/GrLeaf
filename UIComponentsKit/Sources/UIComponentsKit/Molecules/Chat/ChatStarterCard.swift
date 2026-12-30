//
//  ChatStarterCard.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation
import SwiftUI

public struct ChatStarterCard: View {
    private let icon: String
    private let title: LocalizedStringResource
    private let subtitle: LocalizedStringResource
    private let action: () -> Void

    public init(
        icon: String,
        title: LocalizedStringResource,
        subtitle: LocalizedStringResource,
        action: @escaping () -> Void
    ) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 4) {
                Image(systemName: icon)
                    .font(.title2)
                    .accessibilityHidden(true)
                    .padding(.bottom, 5)
                Text(title)
                    .font(.subheadline.bold())
                    .foregroundStyle(.primary)
                Text(subtitle)
                    .font(.footnote)
                    .foregroundStyle(ChatColors.secondaryText)
            }
            .frame(maxWidth: .infinity, minHeight: 76, alignment: .leading)
            .padding(12)
            .background(.background, in: .rect(cornerRadius: 20))
            .overlay {
                RoundedRectangle(cornerRadius: 20)
                    .strokeBorder(ChatColors.outline)
            }
        }
        .buttonStyle(.plain)
    }
}
