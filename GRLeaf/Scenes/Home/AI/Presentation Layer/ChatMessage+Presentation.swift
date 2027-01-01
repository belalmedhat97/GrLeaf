import SwiftUI
import UIComponentsKit

extension ChatMessage {
    var presentation: ChatMessageModel {
        ChatMessageModel(
            id: id,
            text: text,
            photo: photo?.data,
            orientation: photo?.orientation.swiftUIOrientation ?? .up,
            role: role == .user ? .user : .assistant
        )
    }
}

private extension ChatPhotoOrientation {
    var swiftUIOrientation: Image.Orientation {
        switch self {
        case .up: .up
        case .upMirrored: .upMirrored
        case .down: .down
        case .downMirrored: .downMirrored
        case .left: .left
        case .leftMirrored: .leftMirrored
        case .right: .right
        case .rightMirrored: .rightMirrored
        }
    }
}
