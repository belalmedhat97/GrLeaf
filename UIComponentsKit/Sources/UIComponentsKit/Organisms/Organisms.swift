//
//  Organisms.swift
//  UIComponentsKit
//
//  Created by belal medhat on 14/01/2026.
//

import SwiftUI
public enum Organisms {
    public enum Forms {
        @MainActor public static func signIn(_ model: SigninFormModel) -> some View {
            return SigninForm(model)
        }
        
        @MainActor public static func signUp(_ model: SignupFormModel) -> some View {
            return SignupForm(model)
        }
    }
}
