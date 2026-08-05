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

        let gradient = model.slug.familyGradient

        HStack(alignment: .top, spacing: 16) {
            FamilyAvatar(
                title: model.name,
                slug: model.slug
            )
            VStack(alignment: .leading, spacing: 8) {

                Text(model.commonName ?? "\(model.name) Family")
                    .font(.headline)

                Text(model.name)
                    .font(.caption)
                    .foregroundStyle(.tertiary)

                if let division = model.division {

                    Text(division)
                        .font(.caption2.weight(.medium))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(.white.opacity(0.8))
                        .clipShape(Capsule())
                        .padding(.top, 4)
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.secondary)
        }
        .padding(24)
        .background(
            RoundedRectangle(
                cornerRadius: Tokens.Layout.radius(.thirtyTwo)
            )
            .fill(
                LinearGradient(
                    colors: [
                        gradient[0].opacity(0.12),
                        gradient[1].opacity(0.05)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        )
        .overlay(
            RoundedRectangle(
                cornerRadius: Tokens.Layout.radius(.thirtyTwo)
            )
            .strokeBorder(
                gradient[0].opacity(0.15),
                lineWidth: 1
            )
        )
        .shadow(
            color: .black.opacity(0.08),
            radius: 8,
            x: 0,
            y: 3
        )
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }
}

#Preview {

    FamilyCard(
        .init(
            id: 12,
            name: "Araliaceae",
            commonName: nil,
            slug: "araliaceae",
            division: "Angiosperms"
        )
    )
}


