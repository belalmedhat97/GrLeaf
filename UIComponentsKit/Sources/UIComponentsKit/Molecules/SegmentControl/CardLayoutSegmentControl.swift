//
//  CardLayoutSegmentControl.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public enum PlantCardLayout: Hashable {
    case card
    case row
}

struct CardLayoutSegmentControl: View {
    @Binding private var selection: PlantCardLayout

    init(selection: Binding<PlantCardLayout>) {
        _selection = selection
    }

    var body: some View {
        HStack(spacing: 4) {
            segment(icon: "square.grid.2x2", layout: .card, label: "Card layout")
            segment(icon: "list.bullet", layout: .row, label: "Row layout")
        }
        .padding(4)
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private func segment(
        icon: String,
        layout: PlantCardLayout,
        label: String
    ) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selection = layout
            }
        } label: {
            Image(systemName: icon)
                .font(.system(size: 21, weight: .semibold))
                .foregroundStyle(
                    selection == layout
                    ? Color.white
                    : Color.secondary
                )
                .frame(width: 48, height: 44)
                .background(
                    selection == layout
                    ? Tokens.Colors.Backgrounds.darkGreen
                    : Color.clear
                )
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
        .accessibilityAddTraits(selection == layout ? .isSelected : [])
    }
}

#Preview {
    @Previewable @State var selection: PlantCardLayout = .row
    CardLayoutSegmentControl(selection: $selection)
        .padding()
}
