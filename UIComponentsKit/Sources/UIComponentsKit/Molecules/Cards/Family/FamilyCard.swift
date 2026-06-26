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
        VStack{
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 16) {
                    Text(model.commonName ?? "\(model.name) Family")
                        .font(.headline)
                        .padding(.vertical, 8)
                    Text(model.slug)
                            .font(.subheadline)
                            .foregroundStyle(.secondary).padding(.vertical, 8)
                }

                if let familyName = model.division {
                    Divider()
                    Text(familyName)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.white)
                        .clipShape(Capsule())
                }
            }.padding(32)
            .background(.green.opacity(0.1))
                .clipShape(RoundedRectangle(
                    cornerRadius: Tokens.Layout.radius(.thirtyTwo)
                ))
        }
        .padding(16)
        .background(.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: Tokens.Layout.radius(.thirtyTwo)
            )
        )
        .shadow(
            color: .black.opacity(0.08),
            radius: 6,
            x: 0,
            y: 2
        )
    }
}

#Preview {
    FamilyCard(.init(id: 12,
                           name: "Carex",
                           commonName: "Cyperaceae",
                           slug: "Sedge family",
                           division: "Sedge family"))
}
