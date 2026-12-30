//
//  PlantCard.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantCard: View {
    private let model: PlantCardModel
    private let cornerRadius: CGFloat = 24

    init(_ model: PlantCardModel) {
        self.model = model
    }

    var body: some View {
        VStack(spacing: .zero) {
            PlantCardImageSection(
                imageURL: model.iconUrl,
                title: model.title,
                scientificName: model.scientificName
            )
            PlantCardMetadataSection(
                family: model.family,
                genus: model.genus,
                year: model.year,
                rank: model.rank
            )
        }
        .frame(width: 280, height: 340)
        .background(.white)
        .clipShape(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        )
        .shadow(
            color: .black.opacity(0.12),
            radius: 12,
            x: 0,
            y: 6
        )
        .padding(.bottom, 8)
    }
}

#Preview {
    PlantCard(
        .init(
            id: 1,
            iconUrl: URL(
                string: "https://images.unsplash.com/photo-1441974231531-c6227db76b6e"
            ),
            title: "Evergreen oak",
            scientificName: "Quercus rotundifolia",
            family: "Fagaceae",
            genus: "Quercus",
            year: 1785,
            rank: "Species"
        )
    )
    .padding()
}
