//
//  SecureInputField.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import SwiftUI

struct SecureInputField: View {
    @Bindable private var model: BasicInputFieldModel
    init(_ model: BasicInputFieldModel) {
        self.model = model
    }
    var body: some View {
        SecureField(model.placeholder, text: $model.text)
            .padding(Tokens.Layout.padding(.sixteen))
            .textFieldStyle(.plain)
            .font(model.style.font)
            .background(RoundedRectangle(cornerRadius: Tokens.Layout.radius(.twelve))
                .stroke(Tokens.Colors.Borders.lightGray))
            .foregroundStyle(model.style.forground)
    }
}

#Preview {
    SecureInputField(.init(placeholder: "Your password",
                           text: "",
                           style: .primary))
}
