//
//  RegisterViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 14/01/2026.
//

import Foundation
import UIComponentsKit
import Combine
@Observable
final class RegisterViewModel {
    var header: RegisterHeaderModel { getViewHeader(segmentControls.selected) }
    var signInForm: SigninFormModel { getSignInForm() }
    var signUpForm: SignupFormModel { getSignUpForm() }
    var segmentControls: SegmentControlModel<RegisterSegmentTypes> = SegmentControlModel(selected: .signIn)
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        bind()
    }
    
    private func handleButtonTap() {
        print("✅ Parent ViewModel notified")
    }
    
    private func bind() {
        
    }
    
    private func getViewHeader(_ type: RegisterSegmentTypes) -> RegisterHeaderModel {
        let roundedImageModel: RoundedImageModel = .init(image: Tokens.Icons.Leafs.green,
                                                         imageSize: CGSize(width: Tokens.Layout.Components.appAvatarSize,
                                                                           height: Tokens.Layout.Components.appAvatarSize),
                                                         cornerRadius: Tokens.Layout.Components.appAvatarCornerRadius,
                                                         backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
        let primarylabelModel: BasicLabelModel
        let secondarylabelModel: BasicLabelModel
        
        switch type {
        case .signIn:
            primarylabelModel =  .init(text: "Welcome Back",
                                       style: .primary,
                                       isMultiline: true)
            
            secondarylabelModel = .init(text: "Sign in to continue managing your plant collection and tracking care schedules.",
                                        style: .secondary,
                                        isMultiline: true)
        case .signUp:
            primarylabelModel =  .init(text: "Create Account",
                                       style: .primary,
                                       isMultiline: true)
            
            secondarylabelModel = .init(text: "Join our community of plant lovers and start tracking your green collection.",
                                        style: .secondary,
                                        isMultiline: true)
        }
        
        return RegisterHeaderModel(roundedImageModel: roundedImageModel, primarylabelModel: primarylabelModel, secondarylabelModel: secondarylabelModel)
    }
    
    private func getSignUpForm() -> SignupFormModel {
        let nameField: FormInputFieldModel = .init(header: .init(header: "Full name",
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
        
        return SignupFormModel(nameField: nameField, emailField: emailField, passwordField: passwordField, signButton: signButton)
    }
    
    private func getSignInForm() -> SigninFormModel {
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
        
        let signButton: BasicButtonModel = .init(title: "Sign up", style: .primary)
        
        let forgetButton: NoBackgroundButtonModel = .init(title: "Forget Password?", style: .primary)
        
        return SigninFormModel(emailField: emailField, passwordField: passwordField, forgetButton: forgetButton, signButton: signButton)
    }
}

//enum RegisterSegmentTypes: String, CaseIterable, Identifiable {
//    public var id: Self { self }
//
//    case signIn
//    case signUp
//    
//    public var title: String {
//        self.rawValue.capitalized
//    }
//}

