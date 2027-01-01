import SwiftUI

public struct ChatMessageModel: Identifiable {
    public let id: UUID
    let text: String
    let photo: Data?
    let orientation: Image.Orientation
    let role: MessageSender

    public init(id: UUID, text: String, photo: Data?, orientation: Image.Orientation, role: MessageSender) {
        self.id = id
        self.text = text
        self.photo = photo
        self.orientation = orientation
        self.role = role
    }
}
