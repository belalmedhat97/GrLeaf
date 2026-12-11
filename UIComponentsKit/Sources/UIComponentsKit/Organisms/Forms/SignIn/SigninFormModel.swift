//
//  SigninFormModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/01/2026.
//

import Foundation
@Observable
public final class SigninFormModel {
    public var emailField: FormInputFieldModel
    public var passwordField: FormInputFieldModel
    public let forgetButton: NoBackgroundButtonModel
    public var signButton: BasicButtonModel
    public init(emailField: FormInputFieldModel,
                passwordField: FormInputFieldModel,
                forgetButton: NoBackgroundButtonModel,
                signButton: BasicButtonModel) {
        self.emailField = emailField
        self.passwordField = passwordField
        self.forgetButton = forgetButton
        self.signButton = signButton
    }
}
