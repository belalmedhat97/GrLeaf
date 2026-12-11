//
//  SimpleChip.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/07/2026.
//

import SwiftUI
struct DefaultChip: View {
    
    private let model: DefaultChipModel
    init(_ model: DefaultChipModel){
        self.model = model
    }
    var body: some View {
        HStack(spacing: model.style.spacing) {
            Text(model.icon).font(model.style.font)

            Text(model.text)
                .font(model.style.font)
                .foregroundColor(model.style.forground)
                
        }.padding(.horizontal, 12)
            .padding(.vertical, 5)
            .background(model.style.background)
            .cornerRadius(20)

    }
}
#Preview {
    DefaultChip(.init(icon: "🌲",
                text: "icon",
                style: .primary))
}


