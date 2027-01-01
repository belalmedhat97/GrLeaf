//
//  ChatWelcomeTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/12/2026.
//


import SwiftUI

struct ChatWelcomeTemplate: View {

    private let onSelect: (ChatStarter) -> Void

    init(onSelect: @escaping (ChatStarter) -> Void) {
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
    ChatWelcomeTemplate { starter in
        print(starter)
    }
}
