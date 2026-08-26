//
//  EmptyStateCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/08/2026.
//

import SwiftUI

struct EmptyStateCard<Content: View>: View {

    @ViewBuilder
    let content: () -> Content

    var body: some View {
        content()
            .padding(.horizontal, 20)
            .padding(.vertical, 32)
            .frame(maxWidth: .infinity)
            .background(Color(.systemBackground))
            .clipShape(
                RoundedRectangle(cornerRadius: 16)
            )
    }
}


private struct StatusBadge: View {

    let title: String
    let systemName: String

    var body: some View {
        Label(title, systemImage: systemName)
            .font(.system(size: 12, weight: .semibold))
            .foregroundStyle(.red)
            .padding(.horizontal, 12)
            .padding(.vertical, 5)
            .background(Color.red.opacity(0.08))
            .clipShape(Capsule())
    }
}


private struct EmptyStateButton: View {

    enum Style {
        case primary
        case secondary
        case destructive
    }

    let title: String
    let systemName: String?
    let style: Style
    let action: (() -> Void)?

    init(
        title: String,
        systemName: String? = nil,
        style: Style,
        action: (() -> Void)?
    ) {
        self.title = title
        self.systemName = systemName
        self.style = style
        self.action = action
    }

    var body: some View {
        Button {
            action?()
        } label: {
            HStack(spacing: 7) {

                if let systemName {
                    Image(systemName: systemName)
                }

                Text(title)
            }
            .font(.system(size: 14, weight: .semibold))
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 24)
            .padding(.vertical, 11)
            .background(backgroundColor)
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private var backgroundColor: Color {
        switch style {
        case .primary:
            return .green
        case .secondary:
            return Color(.systemGray6)
        case .destructive:
            return .red
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary, .destructive:
            return .white
        case .secondary:
            return .secondary
        }
    }
}
