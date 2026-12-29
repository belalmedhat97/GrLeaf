//
//  PlantChatWelcome.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import SwiftUI
import UIComponentsKit

enum ChatPredefnedPrompt: CaseIterable, Identifiable {
    case identify, diagnosis, care, question

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .identify: "Identify a plant"
        case .diagnosis: "Plant diagnosis"
        case .care: "Care advice"
        case .question: "Ask anything"
        }
    }

    var subtitle: LocalizedStringResource {
        switch self {
        case .identify: "From a photo"
        case .diagnosis: "Spot a problem"
        case .care: "Help it thrive"
        case .question: "Explore with AI"
        }
    }

    var icon: String {
        switch self {
        case .identify: "viewfinder"
        case .diagnosis: "waveform.path.ecg"
        case .care: "drop"
        case .question: "bubble"
        }
    }

    var prompt: String {
        switch self {
        case .identify: String(localized: "What plant is in this photo?")
        case .diagnosis: String(localized: "What could be causing these symptoms in my plant?")
        case .care: String(localized: "How should I care for my ")
        case .question: ""
        }
    }
}

struct PlantChatWelcome: View {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    let onSelect: (ChatPredefnedPrompt) -> Void

    var body: some View {
        VStack(spacing: 28) {
            VStack(spacing: 12) {
                Image(systemName: "leaf")
                    .font(.system(size: 32, weight: .medium))
                    .frame(width: 76, height: 76)
                    .foregroundStyle(Tokens.Colors.Texts.primary)
                    .background(Tokens.Colors.Backgrounds.lightGreen, in: .rect(cornerRadius: 24))
                    .accessibilityHidden(true)
                    .padding(.bottom, 4)
                Text("Let's grow together.")
                    .font(.largeTitle.bold())
                    .accessibilityAddTraits(.isHeader)
                Text("Ask me anything about your plants, or share a photo for a closer look.")
                    .font(.body)
                    .foregroundStyle(ChatColors.secondaryText)
            }
            .multilineTextAlignment(.center)

            LazyVGrid(
                columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: dynamicTypeSize.isAccessibilitySize ? 1 : 2),
                spacing: 10
            ) {
                ForEach(ChatPredefnedPrompt.allCases) { starter in
                    ChatStarterCard(icon: starter.icon, title: starter.title, subtitle: starter.subtitle) {
                        onSelect(starter)
                    }
                }
            }
        }
    }
}
