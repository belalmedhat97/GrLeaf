//
//  PlantCardTitle.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantCardTitle: View {
    let title: String
    let scientificName: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundStyle(.white)
                .lineLimit(2)

            if let scientificName, !scientificName.isEmpty {
                Text(scientificName)
                    .font(.subheadline)
                    .italic()
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(1)
            }
        }
    }
}
