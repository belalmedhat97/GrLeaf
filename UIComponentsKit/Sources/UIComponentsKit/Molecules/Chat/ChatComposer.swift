//
//  ChatComposer.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation
import SwiftUI

public struct ChatComposer: View {

    // MARK: - State
    @Binding private var draft: String
    @Binding var tapOptions: Bool

    // MARK: - Properties

    private let placeholder: LocalizedStringResource
    private let attachment: Image?
    private let canSend: Bool

    // MARK: - Actions

    private let onPressCamera: () -> Void
    private let onPressPhotoLibrary: () -> Void
    private let onRemovePhoto: () -> Void
    private let onSend: () -> Void

    // MARK: - Initialization

    public init(
        placeholder: LocalizedStringResource,
        draft: Binding<String>,
        attachment: Image?,
        canSend: Bool,
        tapOptions: Binding<Bool>,
        onPressCamera: @escaping () -> Void,
        onPressPhotoLibrary: @escaping () -> Void,
        onRemovePhoto: @escaping () -> Void,
        onSend: @escaping () -> Void
    ) {
        self.placeholder = placeholder
        self._draft = draft
        self.attachment = attachment
        self.canSend = canSend
        self._tapOptions = tapOptions
        self.onPressCamera = onPressCamera
        self.onPressPhotoLibrary = onPressPhotoLibrary
        self.onRemovePhoto = onRemovePhoto
        self.onSend = onSend
    }

    // MARK: - Body

    public var body: some View {
         VStack(alignment: .leading, spacing: 8) {
             if let attachment {
                 HStack {
                     attachment
                         .resizable()
                         .scaledToFill()
                         .frame(width: 48, height: 48)
                         .clipShape(.rect(cornerRadius: 8))
                         .accessibilityLabel("Attached photo")

                     Button("Remove photo", systemImage: "xmark.circle") {
                         onRemovePhoto()
                     }
                     .labelStyle(.iconOnly)
                     .frame(minWidth: 44, minHeight: 44)
                 }
                 .padding(.leading, 8)
             }

             HStack(spacing: 8) {
                 Button("Add photo", systemImage: "plus") {
                     self.tapOptions.toggle()
                 }
                 .labelStyle(.iconOnly)
                 .font(.title3)
                 .frame(minWidth: 44, minHeight: 44)
                 .popover(
                     isPresented: $tapOptions,
                     attachmentAnchor: .rect(.bounds),
                     arrowEdge: .bottom
                 ) {
                     VStack(spacing: 0) {
                         Button {
                             tapOptions = false
                             onPressCamera()
                         } label: {
                             HStack {
                                 Text("Take Photo")

                                 Spacer()

                                 Image(systemName: "camera")
                             }
                             .padding(.horizontal, 16)
                             .frame(height: 48)
                             .contentShape(Rectangle())
                         }

                         Divider()

                         Button {
                             tapOptions = false
                             onPressPhotoLibrary()
                         } label: {
                             HStack {
                                 Text("Choose Photo")

                                 Spacer()

                                 Image(systemName: "photo.on.rectangle")
                             }
                             .padding(.horizontal, 16)
                             .frame(height: 48)
                             .contentShape(Rectangle())
                         }
                     }
                     .font(.body)
                     .foregroundStyle(.primary)
                     .buttonStyle(.plain)
                     .frame(width: 220)
                     .fixedSize(horizontal: false, vertical: true)
                     .presentationCompactAdaptation(.popover)
                 }

                 TextField(
                     text: $draft,
                     prompt: Text(placeholder)
                         .foregroundStyle(ChatColors.secondaryText),
                     axis: .vertical
                 ) {
                     Text(placeholder)
                 }
                 .lineLimit(1...4)
//                 .focused(isFocused)
                 .foregroundStyle(.primary)

                 Button {
                     onSend()
                 } label: {
                     Image(systemName: "arrow.up")
                         .font(.headline)
                         .foregroundStyle(.white)
                         .frame(width: 44, height: 44)
                         .background(
                             Tokens.Colors.Backgrounds.darkGreen,
                             in: Circle()
                         )
                 }
                 .accessibilityLabel("Send")
                 .disabled(!canSend)
             }
             .buttonStyle(.plain)
             .padding(5)
             .background(.background, in: .capsule)
             .overlay {
                 Capsule().strokeBorder(ChatColors.outline)
             }
         }
         .padding(.horizontal, 14)
         .padding(.vertical, 10)
     }}

// MARK: - Preview

#Preview {
    @Previewable @FocusState var isFocused: Bool
    @Previewable @State var draft = ""
    @Previewable @State var tapOptions = false

    ChatComposer(
        placeholder: "Ask anything about plants...",
        draft: $draft,
//        isFocused: $isFocused,
        attachment: nil,
        canSend: !draft.isEmpty,
        tapOptions: $tapOptions,
        onPressCamera: {
            print("Take photo")
        },
        onPressPhotoLibrary: {
            print("Choose photo")
        },
        onRemovePhoto: {
            print("Remove photo")
        },
        onSend: {
            draft = ""
        }
    )
}
