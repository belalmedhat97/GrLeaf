//
//  PlantCardImageSection.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantCardImageSection: View {
    let imageURL: URL?
    let title: String
    let scientificName: String?

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RemoteCachedImage(
                url: imageURL,
                content: { image in
                    image.resizable().scaledToFill()
                },
                placeholder: {
                    Color.gray.opacity(0.16)
                        .overlay {
                            Image(systemName: "leaf")
                                .font(.system(size: 36, weight: .medium))
                                .foregroundStyle(.secondary)
                        }
                }
            )
            .frame(width: 280, height: 250)
            .clipped()

            LinearGradient(
                colors: [.clear, .black.opacity(0.72)],
                startPoint: .center,
                endPoint: .bottom
            )
            .allowsHitTesting(false)

            PlantCardTitle(title: title, scientificName: scientificName)
                .padding(12)
        }
        .frame(width: 280, height: 250)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}
