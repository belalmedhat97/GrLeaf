//
//  RegisterViewUIFactory.swift
//  GrLeaf
//
//  Created by belal medhat on 06/02/2026.
//

import SwiftUI
import UIComponentsKit
import NetworkKit
struct RegisterViewUIFactory {
    let authCoordinator: AuthCoordinator
    init(authCoordinator: AuthCoordinator) {
        self.authCoordinator = authCoordinator
    }
    
    @MainActor
    static func getViewHeader(_ type: RegisterSegmentTypes) -> BasicHeaderModel {
        let roundedImageModel: RoundedImageModel = .init(image: Tokens.Icons.Leafs.green,
                                                         imageSize: CGSize(width: Tokens.Layout.size(.sixteen),
                                                                           height: Tokens.Layout.size(.sixteen)),
                                                         cornerRadius: Tokens.Layout.Components.appAvatarCornerRadius, backgroundSize: CGSize(width: Tokens.Layout.Components.appAvatarSize,
                                                                                                                                              height: Tokens.Layout.Components.appAvatarSize),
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
        
        return BasicHeaderModel(roundedImageModel: roundedImageModel, primarylabelModel: primarylabelModel, secondarylabelModel: secondarylabelModel)
    }
    
    static func getSignUpForm() -> SignupFormModel {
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
    
    static func getSignInForm() -> SigninFormModel {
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
        
        let signButton: BasicButtonModel = .init(title: "Sign in", style: .primary)
        
        let forgetButton: NoBackgroundButtonModel = .init(title: "Forget Password?", style: .primary)
        
        return SigninFormModel(emailField: emailField, passwordField: passwordField, forgetButton: forgetButton, signButton: signButton)
    }

    @ViewBuilder
    func makeScreen(_ screen: Screens) -> some View {
        switch screen {
        case .register:
            let nc = ApiClient()
            let rm = RequestManager(client: nc)
            let repo = RegisterRepositoryImpl(provider: rm)
            let repo1 = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
            let useCase = RegisterUseCaseImpl(registerRepository: repo)
            let useSessionCase = CreateSessionUseCaseImpl(authManagerRepository: repo1)
            RegisterView(.init(registerUseCase: useCase,
                               userSessionUseCase: useSessionCase,
                               coordinator: authCoordinator,
                               factory: RegisterViewUIFactory(authCoordinator: AuthCoordinator(router: AuthRouter())),
                               appState: AppState()))

        case .onboarding:
            OnboardingView(viewModel: OnboardingViewModel(coordinator: authCoordinator,
                                                          factory: OnboardingUIViewFactory(authCoordinator: authCoordinator)))
            
        case .forgotPassword:
            let client = ApiClient()
            let networkManager = RequestManager(client: client)
            let registerRepo = ForgotPasswordRepositoryImpl(provider: networkManager)
            let forgotPasswordUseCase = ForgotPasswordUseCaseImpl(forgotPasswordRepository: registerRepo)
            ForgotPassword(.init(forgotPasswordUseCase: forgotPasswordUseCase))
            
        case .home:
            FeedsView()
        }
    }

    @ViewBuilder
    func makeSheet(_ sheet: Sheets) -> some View {
        switch sheet {
        case .emailVerification(let email):
            let client = ApiClient()
            let networkManager = RequestManager(client: client)
            let repository = EmailVerificationRepositoryImpl(provider: networkManager)
            let verificationUseCase = EmailVerificationUseCaseImpl(repository: repository)
            let viewModel = EmailVerificationViewModel(coordinator: authCoordinator,
                                                       emailVerificationUseCase: verificationUseCase,
                                                       email: email)
            EmailVerificationView(viewModel)
        }
    }
}
