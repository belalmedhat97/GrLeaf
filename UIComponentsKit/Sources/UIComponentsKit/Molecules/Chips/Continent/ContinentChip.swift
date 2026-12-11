//
//  ContinentChip.swift
//  UIComponentsKit
//
//  Created by belal medhat on 05/10/2026.
//

import SwiftUI

struct ContinentChip: View {

    let continent: Continent
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ContinentIcon(
                    continent,
                    size: 50
                )
                .foregroundStyle(continent.color)

                Text(continent.title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(continent.color)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
            }
            .frame(
                width: 100,
                height: 100
            )
            .background {
                RoundedRectangle(
                    cornerRadius: 16,
                    style: .continuous
                )
                .fill(continent.color.opacity(0.08))
            }
            .overlay {
                RoundedRectangle(
                    cornerRadius: 16,
                    style: .continuous
                )
                .stroke(
                    continent.color.opacity(0.22),
                    lineWidth: 1
                )
            }
            .contentShape(
                RoundedRectangle(
                    cornerRadius: 16,
                    style: .continuous
                )
            )
        }
        .buttonStyle(ContinentChipButtonStyle())
    }
}

private struct ContinentChipButtonStyle: ButtonStyle {

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(
                configuration.isPressed ? 0.94 : 1
            )
            .opacity(
                configuration.isPressed ? 0.78 : 1
            )
            .animation(
                .snappy(duration: 0.16),
                value: configuration.isPressed
            )
    }
}

#Preview {
    ContinentChip(
        continent: .northAmerica,
        action: {}
    )
    .padding()
}
