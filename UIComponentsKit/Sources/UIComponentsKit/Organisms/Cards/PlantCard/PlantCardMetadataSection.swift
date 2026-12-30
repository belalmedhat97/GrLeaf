//
//  PlantCardMetadataSection.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantCardMetadataSection: View {
    let family: String?
    let genus: String?
    let year: Int?
    let rank: String?

    var body: some View {
        HStack(spacing: .zero) {
            PlantCardMetadataItem(icon: "leaf", title: "Family", value: family ?? "-")
            PlantCardMetadataDivider()
            PlantCardMetadataItem(icon: "tree", title: "Genus", value: genus ?? "-")
            PlantCardMetadataDivider()
            PlantCardMetadataItem(
                icon: "calendar",
                title: "Year",
                value: year.map(String.init) ?? "-"
            )
            PlantCardMetadataDivider()
            PlantCardMetadataItem(icon: "tag", title: "Rank", value: rank ?? "-")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.white)
    }
}
