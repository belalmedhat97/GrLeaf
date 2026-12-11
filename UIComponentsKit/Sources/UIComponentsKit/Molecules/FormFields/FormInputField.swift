//
//  FormInputField.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import SwiftUI

struct FormInputField: View {
    @Bindable private var model: FormInputFieldModel
    init(_ model: FormInputFieldModel) {
        self.model = model
    }
    var body: some View {
        VStack(alignment: .leading, spacing: Tokens.Layout.size(.eight)) {
            Text(model.header.title)
                .font(model.header.style.font)
                .foregroundStyle(model.header.style.forground)
            switch model.type {
            case .normal: Atoms.Textfields.primary(model.body.model)
            case .secure: Atoms.Textfields.secure(model.body.model)
            }
            
        }
    }
}

#Preview {
    FormInputField(.init(header: .init(header: "full name",
                                       headerStyle: .primary),
                         body: .init(model: .init(placeholder: "Enter your name",
                                                  text: "",
                                                  style: .primary), style: .primary),
                         type: .normal))
        
}
