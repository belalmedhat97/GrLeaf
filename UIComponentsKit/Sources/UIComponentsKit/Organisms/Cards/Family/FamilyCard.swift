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

        VStack(spacing: 10) {

            // MARK: - Family Icon

            FamilyAvatar(
                title: model.name,
                slug: model.slug
            )
            .frame(width: 42, height: 42)

            // MARK: - Name

            VStack(spacing: 3) {

                Text(model.name)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(0)
                    .minimumScaleFactor(0.8)
                if let commonName = model.commonName {
                    Text(commonName)
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.75))
                        .lineLimit(1)
                }

            }.padding(.horizontal, 8)
                .padding(.top, model.onlyNameExist ? 8 : 0)

            // MARK: - Division

            if let division = model.division {
                HStack(spacing: 5) {
                    Circle()
                        .fill(.white.opacity(0.8))
                        .frame(width: 5, height: 5)

                    Text(division)
                        .font(.caption2.weight(.medium))
                        .foregroundStyle(.white.opacity(0.9))
                }
                .padding(.horizontal, 9)
                .padding(.vertical, 8)
                .background(
                    .white.opacity(0.2),
                    in: Capsule()
                )
            }
        }
        .frame(width: 160, height: 160)
        .background {
            RoundedRectangle(
                cornerRadius: Tokens.Layout.radius(.sixteen),
                style: .continuous
            )
            .fill(
                LinearGradient(
                    colors: [
                        gradient[0],
                        gradient[1]
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        }
        .overlay {
            RoundedRectangle(
                cornerRadius: Tokens.Layout.radius(.sixteen),
                style: .continuous
            )
            .strokeBorder(
                .white.opacity(0.15),
                lineWidth: 1
            )
        }
    }
}

#Preview {

    FamilyCard(
        .init(
            id: 12,
            name: "Araliaceae",
            commonName: nil,
            slug: "araliaceae",
            division: nil
        )
    )
}


