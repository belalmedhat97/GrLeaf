//
//  QuickInfoCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/07/2026.
//

import SwiftUI

// A compact icon-and-text information molecule.

struct QuickInfoCard: View {
    private let model: QuickInfoModel
    init(_ model: QuickInfoModel) {
        self.model = model
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ZStack {
                RoundedRectangle(cornerRadius: Tokens.Layout.radius(.eight))
                    .fill(Tokens.Colors.Backgrounds.extraLightGreen)
                    .frame(width: 32, height: 32)
                    .shadow(color: .gray, radius: 1)
                Image(systemName: model.systemIcon)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Tokens.Colors.Backgrounds.darkGreen)
            }
            
            Text(model.title)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(Tokens.Colors.Texts.secondary)
                .lineLimit(1)
            
            Text(model.value)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(Tokens.Colors.Backgrounds.darkGray)
                .lineLimit(1)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .frame(minWidth: 100, alignment: .leading)
        .background(Tokens.Colors.Backgrounds.extraLightGreen)
        .cornerRadius(Tokens.Layout.radius(.sixteen))
    }
}

#Preview {
    QuickInfoCard(.init(title: "Family", value: "Araceae", systemIcon: "arrow.triangle.branch"))
}
