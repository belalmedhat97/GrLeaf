//
//  PlantChatThread.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import ImageIO
import SwiftUI
import UIComponentsKit

struct PlantChatThread: View {
    let messages: [ChatMessage]
    let isAnswering: Bool

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(messages) { message in
                        ChatMessageBubble(
                            text: message.text,
                            photo: message.photo.flatMap { photo -> Image? in
                                guard let source = CGImageSourceCreateWithData(photo.data as CFData, nil),
                                      let cgImage = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
                                    return nil
                                }
                                return Image(
                                    cgImage,
                                    scale: 1,
                                    orientation: photo.orientation.swiftUIOrientation,
                                    label: Text("Plant photo")
                                )
                            },
                            role: message.role == .user ? .user : .assistant
                        )
                    }
                    if isAnswering {
                        ProgressView("Thinking…")
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    Color.clear.frame(height: 1).id("conversationEnd")
                }
                .padding(16)
            }
            .scrollDismissesKeyboard(.interactively)
            .onChange(of: messages.count, initial: true) {
                proxy.scrollTo("conversationEnd", anchor: .bottom)
            }
        }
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
