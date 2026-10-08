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
            }
        }
        
    }
}

#Preview {
    let title: BasicLabelModel = .init(text: "Plants",
                                       style: .headline2,
                      isMultiline: true,
                                       multilineTextAlignment: .leading)
    
    SeeAllHeader(
        .init(
            title: title,
            plantsCounter: .init(
                count: 123_234,
                isLoading: false,
                accessibilityLabel: "123234 plants"
            )
        )
    )
}
