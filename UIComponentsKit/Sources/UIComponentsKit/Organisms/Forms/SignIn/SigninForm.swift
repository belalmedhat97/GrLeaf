//
//  SigninForm.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/01/2026.
//

import SwiftUI

struct SigninForm: View {
    @Bindable private var model: SigninFormModel
    private var onTapSign: () -> Void
    init(_ model: SigninFormModel, onTapSign: @escaping () -> Void) {
        self.model = model
        self.onTapSign = onTapSign
    }
    var body: some View {
        VStack(spacing: Tokens.Layout.size(.twenty)) {
            Molecules.FormInput.primary(model.emailField)
            Molecules.FormInput.primary(model.passwordField)
            HStack(){
                Spacer()
                Atoms.Buttons.noBackground(model.forgetButton)
            }.padding(.top, Tokens.Layout.size(.twelve))
            Atoms.Buttons.primary(model.signButton) { onTapSign() }
                .padding(.top, Tokens.Layout.size(.thirtyTwo))
            Spacer()
        }
    }
}

#Preview {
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
    let forgetButton: NoBackgroundButtonModel = .init(title: "Forget Password?", style: .primary)
    let signButton: BasicButtonModel = .init(title: "Sign in",
                           style: .primary)
    
    SigninForm(.init(emailField: emailField,
                     passwordField: passwordField,
                     forgetButton: forgetButton,
                     signButton: signButton),
               onTapSign: {})
}

