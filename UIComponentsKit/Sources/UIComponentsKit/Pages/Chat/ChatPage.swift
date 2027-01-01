import SwiftUI

extension Pages.Screens {
    @MainActor public static func chat(
        messages: [ChatMessageModel],
        isAnswering: Bool,
        draft: Binding<String>,
        attachment: Image?,
        canSend: Bool,
        tapOptions: Binding<Bool>,
        onNewConversation: @escaping () -> Void,
        onSelect: @escaping (ChatStarter) -> Void,
        onPressCamera: @escaping () -> Void,
        onPressPhotoLibrary: @escaping () -> Void,
        onRemovePhoto: @escaping () -> Void,
        onSend: @escaping () -> Void
    ) -> some View {
        ChatPage(
            messages: messages,
            isAnswering: isAnswering,
            draft: draft,
            attachment: attachment,
            canSend: canSend,
            tapOptions: tapOptions,
            onNewConversation: onNewConversation,
            onSelect: onSelect,
            onPressCamera: onPressCamera,
            onPressPhotoLibrary: onPressPhotoLibrary,
            onRemovePhoto: onRemovePhoto,
            onSend: onSend
        )
    }
}

struct ChatPage: View {
    let messages: [ChatMessageModel]
    let isAnswering: Bool
    let draft: Binding<String>
    let attachment: Image?
    let canSend: Bool
    let tapOptions: Binding<Bool>
    let onNewConversation: () -> Void
    let onSelect: (ChatStarter) -> Void
    let onPressCamera: () -> Void
    let onPressPhotoLibrary: () -> Void
    let onRemovePhoto: () -> Void
    let onSend: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            PlantChatHeader(onNewConversation: onNewConversation)
            if messages.isEmpty {
                ChatWelcomeTemplate(onSelect: onSelect)
            } else {
                PlantChatThread(messages: messages, isAnswering: isAnswering)
            }
            ChatComposer(
                placeholder: "Ask GRLeaf AI…",
                draft: draft,
                attachment: attachment,
                canSend: canSend,
                tapOptions: tapOptions,
                onPressCamera: onPressCamera,
                onPressPhotoLibrary: onPressPhotoLibrary,
                onRemovePhoto: onRemovePhoto,
                onSend: onSend
            )
        }
        .foregroundStyle(ChatColors.accent)
        .background(.background)
    }
}
