//
//  FamilyCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/06/2026.
//

import SwiftUI

struct FamilyCard: View {

    private let model: FamilyCardModel

    init(_ model: FamilyCardModel) {
        self.model = model
    }

    var body: some View {
        HStack(spacing: 0) {
            Color.blue
                .frame(width: 10)

            VStack(alignment: .leading, spacing: 4) {
                Text(model.name)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(Tokens.Colors.Texts.primary)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)

                if let detail {
                    Text(detail)
                        .font(.subheadline)
                        .foregroundStyle(Tokens.Colors.Texts.secondary)
                        .lineLimit(1)
                }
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

    private var detail: String? {
        model.commonName ?? model.division
    }
}

#Preview {
    HStack {
        FamilyCard(
            .init(
                id: 12,
                name: "Araliaceae",
                commonName: "Ginseng family",
                slug: "araliaceae",
                division: nil
            )
        )

        FamilyCard(
            .init(
                id: 13,
                name: "Opiliaceae",
                commonName: nil,
                slug: "opiliaceae",
                division: nil
            )
        )
    }
    .padding()
}
