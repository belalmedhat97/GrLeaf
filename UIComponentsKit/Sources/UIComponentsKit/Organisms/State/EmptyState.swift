//
//  NoPlantsEmptyState.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/08/2026.
//
import SwiftUI
struct EmptyState: View {
    private let model: ViewStateModel
    init(_ model: ViewStateModel) {
        self.model = model
    }
    var body: some View {
        EmptyStateCard {
            VStack(spacing: 0) {
                StateImage(model.icon)
                    .padding(.bottom, 20)
                Text(model.title)
                    .font(.system(size: 18,
                                  weight: .bold))
                    .foregroundStyle(.primary)
                    .padding(.bottom, 8)
                Text(model.body)
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
                    .frame(maxWidth: 240)
                    .padding(.bottom, 24)
            }
        }
    }
}
#Preview {
    let icon = StateImageModel(systemName: "leaf",
                               size: 80,
                               background: Tokens.Colors.Backgrounds.lightGreen,
                               foreground: Tokens.Colors.Texts.subtitle)
    EmptyState(.init(title: "No Plants Found",
                     body: "We couldn't find any plants matching your search. Try adjusting your filters or explore our full collection.",
                     icon: icon))
}
