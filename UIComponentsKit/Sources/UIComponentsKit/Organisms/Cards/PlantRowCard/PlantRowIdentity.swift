//
//  PlantRowIdentity.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantRowIdentity: View {
    let title: String
    let scientificName: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundStyle(.primary)
                .lineLimit(1)

            if let scientificName, !scientificName.isEmpty {
                Text(scientificName)
                    .font(.subheadline)
                    .italic()
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
    }
}
