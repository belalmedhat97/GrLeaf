//
//  PlantDetailActions.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public struct PlantDetailActions: ToolbarContent {
    private let isSaved: Bool
    private let isUpdating: Bool
    private let shareText: String
    private let onToggleFavorite: () -> Void

    public init(
        isSaved: Bool,
        isUpdating: Bool,
        shareText: String,
        onToggleFavorite: @escaping () -> Void
    ) {
        self.isSaved = isSaved
        self.isUpdating = isUpdating
        self.shareText = shareText
        self.onToggleFavorite = onToggleFavorite
    }

    public var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button(action: onToggleFavorite) {
                if isUpdating {
                    ProgressView()
                        .frame(width: 44, height: 44)
                } else {
                    CircularActionLabel(
                        systemName: isSaved ? "heart.fill" : "heart",
                        tint: isSaved ? .red : .secondary
                    )
                }
            }
            .buttonStyle(.plain)
            .disabled(isUpdating)
            .accessibilityLabel(isSaved ? "Remove from saved plants" : "Save plant")
        }

        if #available(iOS 26.0, *) {
            ToolbarSpacer(.fixed, placement: .topBarTrailing)
        }

        ToolbarItem(placement: .topBarTrailing) {
            ShareLink(item: shareText) {
                CircularActionLabel(
                    systemName: "square.and.arrow.up",
                    tint: .secondary
                )
            }
            .buttonStyle(.plain)
            .disabled(shareText.isEmpty)
            .accessibilityLabel("Share plant")
        }
    }
}
