//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/08/2026.
//

import SwiftUI

struct SeeAllHeader: View {
    private let model: SeeAllHeaderModel
    init(_ model: SeeAllHeaderModel) {
        self.model = model
    }
    var body: some View {
        VStack {
            HStack() {
                Atoms.Labels.primary(model.title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom, Tokens.Layout.size(.twelve))
                Atoms.Labels.primary(model.itemsAvailable)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
            }
        }
        
    }
}

#Preview {
    let title: BasicLabelModel = .init(text: "Plants",
                                       style: .headline2,
                      isMultiline: true,
                                       multilineTextAlignment: .leading)
    
    let itemsAvailable: BasicLabelModel = .init(text: "123234 plants",
                                       style: .hint)
                                                    
        SeeAllHeader(.init(title: title,
                       itemsAvailable: itemsAvailable))
}
