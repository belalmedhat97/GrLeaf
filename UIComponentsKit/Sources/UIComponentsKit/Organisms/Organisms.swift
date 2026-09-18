//
//  Organisms.swift
//  UIComponentsKit
//
//  Created by belal medhat on 14/01/2026.
//

import SwiftUI
public enum Organisms {
    public enum Cards {
        @MainActor public static func info(_ model: PerDaySectionModel) -> some View {
            PerDaySection(model)
        }
    }
    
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
                    @ViewBuilder cell: @escaping (Item) -> Content,
                    onHeaderTap: @escaping ()->() = {}
                ) -> some View {
                    FeaturedSection(model, cell: cell, onHeaderTap: onHeaderTap)
                }
        
        @MainActor public static func family<Item: Hashable, Content: View>(
                    _ model: GenericHorizontalSectionModel<Item>,
                    @ViewBuilder cell: @escaping (Item) -> Content,
                    onHeaderTap: @escaping ()->() = {}
                ) -> some View {
                    GenericHorizontalSection(model, cell: cell, onHeaderTap: onHeaderTap)
                }
        
        @MainActor public static func familyDetails<Item: Hashable, Content: View>(
                    _ model: FamilyDetailsSectionModel<Item>,
                    @ViewBuilder cell: @escaping (Item) -> Content
                ) -> some View {
                    FamilyDetailsSection(model, cell: cell)
                }
        
        @MainActor public static func plant(_ model: PerDaySectionModel) -> some View {
            PerDaySection(model)
        }

        
    }
}
