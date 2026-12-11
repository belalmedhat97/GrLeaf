//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/08/2026.
//

import SwiftUI

struct FilterChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    isSelected
                    ? Color(red: 0.16, green: 0.55, blue: 0.42)
                    : Color(red: 0.92, green: 0.96, blue: 0.93)
                )
                .foregroundColor(
                    isSelected ? .white : Color(red: 0.15, green: 0.3, blue: 0.2)
                )
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(
                            isSelected ? Color.clear : Color(red: 0.7, green: 0.65, blue: 0.9),
                            lineWidth: 1
                        )
                )
        }
    }
}





