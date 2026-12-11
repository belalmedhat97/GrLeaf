//
//  GenusCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/09/2026.
//

import SwiftUI

struct GenusCard: View {

    private let model: GenusCardModel

    init(_ model: GenusCardModel) {
        self.model = model
    }

    var body: some View {
        HStack(spacing: 0) {
            Color.green
                .frame(width: 10)

            VStack(alignment: .leading, spacing: 4) {
                Text(model.genusName)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(Tokens.Colors.Texts.primary)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)

                Text(model.familyName)
                    .font(.subheadline)
                    .foregroundStyle(Tokens.Colors.Texts.secondary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
        }
        .frame(width: 240, height: 100)
        .background(Color(uiColor: .systemBackground))
        .clipShape(
            RoundedRectangle(
                cornerRadius: Tokens.Layout.radius(.sixteen),
                style: .continuous
            )
        )
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 4)
        .padding(.vertical, 8)
    }
}

#Preview {
    HStack {
        GenusCard(
            .init(
                genusName: "Andeimalva",
                familyName: "Malvaceae"
            )
        )

        GenusCard(
            .init(
                genusName: "Anderbergia",
                familyName: "Asteraceae"
            )
        )
    }
    .padding()
}
