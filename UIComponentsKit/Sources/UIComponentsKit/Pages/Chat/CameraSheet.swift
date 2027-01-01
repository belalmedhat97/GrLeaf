import SwiftUI
import UIKit

extension Pages.Sheets {
    @MainActor public static func camera(
        onPick: @escaping (UIImage) -> Void,
        onDismiss: @escaping () -> Void
    ) -> some View {
        CameraPicker(onPick: onPick, onDismiss: onDismiss)
            .ignoresSafeArea()
    }
}
