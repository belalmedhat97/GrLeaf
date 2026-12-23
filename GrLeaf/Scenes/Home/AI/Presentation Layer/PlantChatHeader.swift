//
//  PlantChatHeader.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import SwiftUI
import UIComponentsKit

struct PlantChatHeader: View {
    let onNewConversation: () -> Void

    var body: some View {
        HStack {
            Text("GRleaf AI")
                .font(.title.bold())
                .accessibilityAddTraits(.isHeader)
            Spacer()
            Button(action: onNewConversation) {
                Image(systemName: "square.and.pencil")
                    .font(.title3)
                    .frame(width: 48, height: 48)
                    .foregroundStyle(Tokens.Colors.Texts.primary)
                    .background(Tokens.Colors.Backgrounds.lightGreen, in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("New conversation")
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
    }
}
