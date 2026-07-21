//
//  SimpleChip.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/07/2026.
//

import SwiftUI
struct SimpleChip: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(.system(size: 13, weight: .medium))
            .foregroundColor(Tokens.Colors.Backgrounds.darkGreen)
            .padding(.horizontal, 12)
            .padding(.vertical, 5)
            .background(Tokens.Colors.Backgrounds.extraLightGreen)
            .cornerRadius(20)
    }
}
