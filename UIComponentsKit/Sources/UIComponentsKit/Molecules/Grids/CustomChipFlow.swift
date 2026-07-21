//
//  CustomChipFlow.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/07/2026.
//

import SwiftUI
struct CustomChipFlow: View {
    let chips: [String]
    
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 160, maximum: 160),
                                     spacing: 8)],
                  alignment: .leading, spacing: 8) {
            ForEach(chips, id: \.self) { chip in
                SimpleChip(text: chip)
            }
        }
    }
}
