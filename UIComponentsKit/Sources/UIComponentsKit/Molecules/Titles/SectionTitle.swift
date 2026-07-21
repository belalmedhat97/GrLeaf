//
//  SectionTitle.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/07/2026.
//

import SwiftUI

struct SectionTitle: View {
    private let model: SectionTitleModel
    init(_ model: SectionTitleModel) {
        self.model = model
    }
    
    var body: some View {
        HStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: Tokens.Layout.radius(.eight))
                    .fill(Tokens.Colors.Backgrounds.extraLightGreen)
                    .frame(width: 28, height: 28)
                Image(systemName: model.systemIcon)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Tokens.Colors.Backgrounds.darkGreen)
            }
            Text(model.title)
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(Tokens.Colors.Texts.secondary)
            Spacer()
        }
    }
}
#Preview {
    SectionTitle(.init(title: "Quick Info",
                       systemIcon: "square.grid.2x2"))
//    SectionTitle(title: String, systemIcon: <#String#>)
}
