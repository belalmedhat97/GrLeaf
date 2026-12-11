//
//  FilterButton.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/08/2026.
//


import SwiftUI

struct FilterButton: View {
    
    let action: () -> Void
    var isActiveFilter: Bool = false
    init(
        action: @escaping () -> Void,
        isActiveFilter: Bool = false
    ) {
        self.action = action
        self.isActiveFilter = isActiveFilter
    }
    
    var body: some View {
        Button(action: {
            action()
        }) {
            Image(Tokens.Icons.Objects.Generics.filter)
                .renderingMode(.template)
                .foregroundStyle(.white)
                .frame(
                    width: Tokens.Layout.size(.fortyEight),
                    height: Tokens.Layout.size(.fortyEight)
                )
                .background {
                    RoundedRectangle(
                        cornerRadius: Tokens.Layout.radius(.twelve)
                    )
                    .fill(
                        Tokens.Colors.Backgrounds.darkGreen
                    )
                }.overlay(alignment: .topTrailing) {
                    if isActiveFilter {
                        Circle()
                            .fill(.red)
                            .frame(width: 16, height: 16)
                            .offset(x: -2, y: -6)
                    }

                }
            
        }
        .buttonStyle(.plain)
        
    }
}
#Preview {
    FilterButton(action: {})
}
