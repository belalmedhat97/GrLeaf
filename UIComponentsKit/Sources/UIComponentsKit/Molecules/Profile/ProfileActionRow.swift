//
//  ProfileActionRow.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public struct ProfileActionRowModel: Identifiable {
    public let id: String
    public let title: String
    public let subtitle: String?
    public let systemImage: String
    public let value: String?
    public let isDestructive: Bool

    public init(id: String, title: String, subtitle: String? = nil, systemImage: String, value: String? = nil, isDestructive: Bool = false) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.systemImage = systemImage
        self.value = value
        self.isDestructive = isDestructive
    }
}

public struct ProfileActionRow: View {
    private let model: ProfileActionRowModel
    private let action: () -> Void

    public init(_ model: ProfileActionRowModel, action: @escaping () -> Void) {
        self.model = model
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                ProfileIcon(systemName: model.systemImage, color: model.isDestructive ? .red : Tokens.Colors.Backgrounds.darkGreen)
                VStack(alignment: .leading, spacing: 3) {
                    Text(model.title).font(.body.weight(.semibold)).foregroundStyle(model.isDestructive ? .red : .primary)
                    if let subtitle = model.subtitle {
                        Text(subtitle).font(.caption).foregroundStyle(.secondary)
                    }
                }
                Spacer(minLength: 8)
                if let value = model.value {
                    Text(value).font(.subheadline).foregroundStyle(.secondary).lineLimit(1)
                }
                Image(systemName: "chevron.right").font(.caption.weight(.semibold)).foregroundStyle(.tertiary)
            }
            .padding(.vertical, 12)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }
}
