//
//  PlantRowThumbnail.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantRowThumbnail: View {
    let url: URL?

    var body: some View {
        RemoteCachedImage(
            url: url,
            content: { image in
                image.resizable().scaledToFill()
            },
            placeholder: {
                Color.gray.opacity(0.14)
                    .overlay {
                        Image(systemName: "leaf")
                            .font(.system(size: 28, weight: .medium))
                            .foregroundStyle(.secondary)
                    }
            }
        )
        .frame(width: 92, height: 92)
        .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
    }
}
