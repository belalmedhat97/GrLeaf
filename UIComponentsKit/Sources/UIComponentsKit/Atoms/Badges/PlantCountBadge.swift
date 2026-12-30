//
//  PlantCountBadge.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct PlantCountBadge: View {
    let count: Int
    let accessibilityLabel: String

    var body: some View {
        HStack(spacing: Tokens.Layout.size(.four)) {
            Image(systemName: "leaf.fill")
            Text(count.formatted())
                .contentTransition(.numericText(value: Double(count)))
        }
            .font(.headline)
            .foregroundStyle(Tokens.Colors.Backgrounds.darkGreen)
            .padding(.horizontal, Tokens.Layout.size(.twelve))
            .padding(.vertical, Tokens.Layout.size(.eight))
            .background(.green.opacity(0.12), in: Capsule())
            .accessibilityLabel(accessibilityLabel)
    }
}
