//
//  PlantChatThread.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import ImageIO
import SwiftUI

struct PlantChatThread: View {
    let messages: [ChatMessageModel]
    let isAnswering: Bool

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(messages) { message in
                        ChatMessageBubble(
                            text: message.text,
                            photo: message.photo.flatMap { photo -> Image? in
                                guard let source = CGImageSourceCreateWithData(photo as CFData, nil),
                                      let cgImage = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
                                    return nil
                                }
                                return Image(
                                    cgImage,
                                    scale: 1,
                                    orientation: message.orientation,
                                    label: Text("Plant photo")
                                )
                            },
                            role: message.role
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
