//
//  SignupForm.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import Foundation
@Observable
public final class SignupFormModel {
    public var nameField: FormInputFieldModel
    public var emailField: FormInputFieldModel
    public var passwordField: FormInputFieldModel
    public var signButton: BasicButtonModel
    public init(nameField: FormInputFieldModel,
                emailField: FormInputFieldModel,
                passwordField: FormInputFieldModel,
                signButton: BasicButtonModel) {
        self.nameField = nameField
        self.emailField = emailField
        self.passwordField = passwordField
        self.signButton = signButton
    }
}
