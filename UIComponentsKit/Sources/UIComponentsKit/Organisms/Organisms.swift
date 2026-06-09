//
//  Organisms.swift
//  UIComponentsKit
//
//  Created by belal medhat on 14/01/2026.
//

import SwiftUI
public enum Organisms {
    public enum Forms {
        @MainActor public static func signIn(_ model: SigninFormModel, onTapSignIn: @escaping () -> Void) -> some View {
            return SigninForm(model, onTapSign: onTapSignIn)
        }
        
        @MainActor public static func signUp(_ model: SignupFormModel, onTapSignUp: @escaping ()-> Void) -> some View {
            return SignupForm(model, onTapSign: onTapSignUp)
        }
    }
    
    public enum Sections {
        @MainActor public static func featured<Item: Hashable, Content: View>(
                    _ model: FeaturedSectionModel<Item>,
                    @ViewBuilder cell: @escaping (Item) -> Content
                ) -> some View {
                    FeaturedSection(model, cell: cell)
                }
    }
}
