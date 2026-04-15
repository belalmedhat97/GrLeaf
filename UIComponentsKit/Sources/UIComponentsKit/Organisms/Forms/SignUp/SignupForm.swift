//
//  SignupForm.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import SwiftUI

struct SignupForm: View {
    private let model: SignupFormModel
    init(_ model: SignupFormModel) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: Tokens.Layout.size(.twenty)) {
            Molecules.FormInput.primary(model.nameField)
            Molecules.FormInput.primary(model.emailField)
            Molecules.FormInput.primary(model.passwordField)
            Atoms.Buttons.primary(model.signButton)
                .padding(.top, Tokens.Layout.padding(.thirtyTwo))
            Spacer()
        }
    }
}

#Preview {
    let nameField: FormInputFieldModel = .init(header: .init(header: "full name",
                                                             headerStyle: .primary),
                                               body: .init(model: .init(placeholder: "Enter your name",
                                                                        text: "",
                                                                        style: .primary), style: .secondary),
                                               type: .normal)
    let emailField: FormInputFieldModel = .init(header: .init(header: "Email",
                                                              headerStyle: .primary),
                                                body: .init(model: .init(placeholder: "Enter your email",
                                                                         text: "",
                                                                         style: .primary), style: .secondary),
                                                type: .normal)
    let passwordField: FormInputFieldModel = .init(header: .init(header: "Password",
                                                                 headerStyle: .primary),
                                                   body: .init(model: .init(placeholder: "Enter your password",
                                                                            text: "",
                                                                            style: .primary), style: .secondary),
                                                   type: .secure)
    let signButton: BasicButtonModel = .init(title: "Sign up",
                           style: .primary)
    
    SignupForm(.init(nameField: nameField,
                     emailField: emailField,
                     passwordField: passwordField,
                     signButton: signButton))
}
