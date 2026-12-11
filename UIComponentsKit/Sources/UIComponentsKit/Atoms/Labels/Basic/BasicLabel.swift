//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 26/12/2025.
//

import SwiftUI

struct BasicLabel: View {
    private let model: BasicLabelModel
    init(_ model: BasicLabelModel) {
        self.model = model
    }
    var body: some View {
        Text(model.text)
            .font(model.style.font)
            .foregroundStyle(model.style.forground)
            .multilineTextAlignment(model.multilineTextAlignment)
            .splitIntoMultiLine(model.isMultiline)
    }
}

#Preview {
    BasicLabel(.init(text: "Your Personal \n Plant Guide",
                style: .primary,
                isMultiline: true))
}
