//
//  PlantRowMetadata.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantRowMetadata: View {
    let icon: String
    let value: String

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))

            Text(value)
                .font(.caption)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .foregroundStyle(Tokens.Colors.Backgrounds.darkGreen)
    }
}
