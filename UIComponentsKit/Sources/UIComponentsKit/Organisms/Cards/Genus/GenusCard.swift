//
//  GenusCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/09/2026.
//

import SwiftUI
// ORGANISM: The full 3/4 white, 1/4 green square card
struct GenusCard: View {
    private let model: GenusCardModel
    init(_ model: GenusCardModel) {
        self.model = model
    }
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                // Top Section (3/4 height, full width)
                ZStack {
                    Color.white
                    BasicLabel(.init(text: model.genusName, style: .body))
                        .lineLimit(2)
                        .minimumScaleFactor(0.5)
                        .padding(6)
                }
                .frame(height: geometry.size.height * 0.75)
                
                // Bottom Section (1/4 height, full width)
                ZStack {
                    Color(Tokens.Colors.Backgrounds.lightGreen) // Muted light green
                    BasicLabel(.init(text: model.familyName, style: .secondary))
                }
                .frame(height: geometry.size.height * 0.25)
            }
        }.frame(width: 180, height: 150)
        .aspectRatio(1.0, contentMode: .fit) // Enforces perfect square shape
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 4)
        .padding(.vertical, 16)
        
    }
}
#Preview {
    GenusCard(.init(genusName: " Genus Genus Genus Genus Genus Genus",
                    familyName: "Family"))
}
