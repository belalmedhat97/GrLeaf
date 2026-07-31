//
//  AboutCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 20/07/2026.
//

import SwiftUI

struct AboutCard: View {
    private let model: AboutCardModel
    init(_ model: AboutCardModel) {
        self.model = model
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let description = model.description {
                Text(description)
                    .font(.system(size: 15))
                    .lineSpacing(4)
                    .foregroundColor(Tokens.Colors.Texts.secondary)
                    .padding(.bottom, 4)
            }
            
            VStack(spacing: 8) {
                AboutRow(label: model.observationsTitle, value: model.observations)
                AboutRow(label: model.authorTitle, value: model.author)
                AboutRow(label: model.BibliographyTitle, value: model.Bibliography)
            }
        }
        .padding(18)
        .background(.white)
        .cornerRadius(Tokens.Layout.radius(.twentyFour))
        .overlay(
            RoundedRectangle(cornerRadius: Tokens.Layout.radius(.twentyFour))
                .stroke(Tokens.Colors.Borders.lightGray, lineWidth: 1)
        )
    }
}

#Preview {
    AboutCard(.init(description: "Monstera deliciosa, commonly known as the Swiss cheese plant, is a species of flowering plant native to tropical forests of southern Mexico and Central America. It is widely cultivated as a houseplant for its striking, large-lobed leaves.",
                    observationsTitle: "Observations",
                    observations: "8,241 recorded worldwide",
                    authorTitle: "Author",
                    author: "F.M. Liebmann",
                    BibliographyTitle: "Bibliography",
                    Bibliography: "Vidensk. Meddel. Naturhist. Foren. Kjøbenhavn (1849)"))
}
