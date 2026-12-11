//
//  AboutRow.swift
//  UIComponentsKit
//
//  Created by belal medhat on 20/07/2026.
//


import SwiftUI

// A reusable label-value molecule.
struct AboutRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text(label)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(Tokens.Colors.Backgrounds.darkGreen)
                .frame(width: 95, alignment: .leading)
            Text(value)
                .font(.system(size: 13))
                .foregroundColor(Tokens.Colors.Backgrounds.darkGray)
            Spacer()
        }
    }
}
