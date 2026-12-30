//
//  PlantRowCard.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantRowCard: View {
    private let model: PlantCardModel

    init(_ model: PlantCardModel) {
        self.model = model
    }

    var body: some View {
        HStack(spacing: 14) {
            PlantRowThumbnail(url: model.iconUrl)

            VStack(alignment: .leading, spacing: 8) {
                PlantRowIdentity(
                    title: model.title,
                    scientificName: model.scientificName
                )

                HStack(spacing: 14) {
                    PlantRowMetadata(icon: "leaf", value: model.family ?? "-")
                    PlantRowMetadata(icon: "tree", value: model.genus ?? "-")
                    PlantRowMetadata(
                        icon: "calendar",
                        value: model.year.map(String.init) ?? "-"
                    )
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 116, maxHeight: 116)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 4)
        .padding(.vertical, 6)
    }
}

#Preview {
    PlantRowCard(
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
    .background(Color.gray.opacity(0.08))
}
