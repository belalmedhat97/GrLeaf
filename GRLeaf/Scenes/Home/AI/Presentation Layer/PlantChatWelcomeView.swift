//
//  PlantChatWelcomeView.swift
//  GrLeaf
//
//  Created by belal medhat on 22/12/2026.
//


import SwiftUI

struct ChatWelcomeView: View {

    private let onSelect: (ChatPredefnedPrompt) -> Void

    init(onSelect: @escaping (ChatPredefnedPrompt) -> Void) {
        self.onSelect = onSelect
    }

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                PlantChatWelcome(onSelect: onSelect)
                    .padding(20)
                    .frame(minHeight: geometry.size.height)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }
}

#Preview {
    ChatWelcomeView { starter in
        print(starter)
    }
}
