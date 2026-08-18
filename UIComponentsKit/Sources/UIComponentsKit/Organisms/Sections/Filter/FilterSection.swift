//
//  FilterSectionGroup.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/08/2026.
//

import SwiftUI
struct FilterSection: View {
    @Binding var section: FilterSectionInfo

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(section.title)
                .font(.headline)
                .foregroundColor(Color(red: 0.2, green: 0.25, blue: 0.2))

            FilterFlowLayout(spacing: 8) {
                ForEach(section.options) { option in
                    FilterChip(
                        label: option.label,
                        isSelected: section.selectedOptionID == option.id,
                        action: {
                            section.selectedOptionID = option.id
                        }
                    )
                }
            }
        }
    }
}

