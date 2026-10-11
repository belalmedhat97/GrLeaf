import SwiftUI

public struct PlantDetailActions: ToolbarContent {
    @Binding private var isSaved: Bool
    private let shareText: String

    public init(isSaved: Binding<Bool>, shareText: String) {
        self._isSaved = isSaved
        self.shareText = shareText
    }

    public var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button {
                isSaved.toggle()
            } label: {
                CircularActionLabel(
                    systemName: isSaved ? "heart.fill" : "heart",
                    tint: isSaved ? .red : .secondary
                )
            }
            .buttonStyle(.plain)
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
