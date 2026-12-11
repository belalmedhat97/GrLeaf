//
//  BasicInputField.swift
//  UIComponentsKit
//
//  Created by belal medhat on 06/01/2026.
//

import SwiftUI

struct BasicInputField: View {
    @Bindable private var model: BasicInputFieldModel
    init(_ model: BasicInputFieldModel) {
        self.model = model
    }
    var body: some View {
        VStack(alignment: .leading, spacing: Tokens.Layout.size(.eight)) {
            TextField(model.placeholder, text: $model.text)
                .padding(Tokens.Layout.padding(.sixteen))
                .textFieldStyle(.plain)
                .font(model.style.font)
                .background(RoundedRectangle(cornerRadius: Tokens.Layout.radius(.twelve))
                    .stroke(Tokens.Colors.Borders.lightGray))
                .foregroundStyle(model.style.forground)
        }
    }
}

#Preview {
    BasicInputField(.init(placeholder: "Enter your name",
                          text: "",
                          style: .primary))
}
