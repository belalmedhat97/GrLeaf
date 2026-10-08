//
//  GeographySelectionChip.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/10/2026.
//


import SwiftUI


struct GeographySelectionChip: View {
    private let model: GeographySelectionChipModel

    init(_ model: GeographySelectionChipModel) {
        self.model = model
    }

    var body: some View {
        Button(action: model.action) {
            HStack(spacing: Tokens.Layout.size(.eight)) {
                if let icon = model.icon {
                    Text(icon)
                }

                Text(model.title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(1)
            }
            .foregroundStyle(model.isSelected ? Color.white : Color.primary)
            .padding(.horizontal, Tokens.Layout.size(.sixteen))
            .frame(minHeight: 48)
            .background(
                model.isSelected
                    ? AnyShapeStyle(Tokens.Colors.Backgrounds.darkGreen)
                    : AnyShapeStyle(Color(.secondarySystemGroupedBackground)),
                in: RoundedRectangle(
                    cornerRadius: Tokens.Layout.radius(.sixteen),
                    style: .continuous
                )
            )
            .overlay {
                if model.isSelected {
                    RoundedRectangle(
                        cornerRadius: Tokens.Layout.radius(.sixteen),
                        style: .continuous
                    )
                    .stroke(Tokens.Colors.Backgrounds.darkGreen, lineWidth: 1)
                }
            }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(model.isSelected ? .isSelected : [])
    }
}
#Preview {
    GeographySelectionChip(.init(title: "all", isSelected: true, action: {}))
}
