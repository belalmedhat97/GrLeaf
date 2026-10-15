import SwiftUI

public struct PlantDetailActions: ToolbarContent {
    private let isSaved: Bool
    private let isSaving: Bool
    private let shareText: String
    private let onSave: () -> Void

    public init(
        isSaved: Bool,
        isSaving: Bool,
        shareText: String,
        onSave: @escaping () -> Void
    ) {
        self.isSaved = isSaved
        self.isSaving = isSaving
        self.shareText = shareText
        self.onSave = onSave
    }

    public var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button(action: onSave) {
                CircularActionLabel(
                    systemName: isSaved ? "heart.fill" : "heart",
                    tint: isSaved ? .red : .secondary
                )
            }
            .buttonStyle(.plain)
            .disabled(isSaved || isSaving)
            .accessibilityLabel(isSaved ? "Saved plant" : "Save plant")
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
