import Foundation

public struct SelectionMenuOption: Identifiable, Hashable, Sendable {
    public let id: String
    public let title: String

    public init(id: String, title: String) {
        self.id = id
        self.title = title
    }
}

public struct SelectionMenuModel: Sendable {
    public let title: String
    public let systemImage: String
    public let options: [SelectionMenuOption]
    public let selectedID: String?
    public let placeholder: String

    public init(
        title: String,
        systemImage: String,
        options: [SelectionMenuOption],
        selectedID: String?,
        placeholder: String
    ) {
        self.title = title
        self.systemImage = systemImage
        self.options = options
        self.selectedID = selectedID
        self.placeholder = placeholder
    }
}
