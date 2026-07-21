//
//  TaxonomyNode.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/07/2026.
//

import SwiftUI
struct TaxonomyNode: View {
    private let model: TaxonomyNodeModel
    init(_ model: TaxonomyNodeModel) {
        self.model = model
    }
    
    var body: some View {
        HStack {
            Text(model.rank.uppercased())
                .font(.system(size: 11, weight: .semibold, design: .monospaced))
                .foregroundColor(model.isActive ? Tokens.Colors.Backgrounds.darkGreen : Tokens.Colors.Texts.secondary)
            Spacer()
            Text(model.name)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(model.isActive ? Tokens.Colors.Texts.subtitle : .black)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(model.isActive ? Tokens.Colors.Backgrounds.extraLightGreen : Tokens.Colors.Backgrounds.extraLightGreen)
        .cornerRadius(Tokens.Layout.size(.twelve))
        .overlay(
            RoundedRectangle(cornerRadius: Tokens.Layout.size(.twelve))
                .stroke(model.isActive ? Tokens.Colors.Backgrounds.darkGreen : Color.clear, lineWidth: model.isActive ? 1.5 : 0)
        )
    }
}
#Preview {
    TaxonomyNode(.init(rank: "Kingdom", name: "Plantee", isActive: false))
}
