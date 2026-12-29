//
//  RegisterViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 14/01/2026.
//

import UIComponentsKit
import SwiftUI

@Observable
final class RegisterViewModel {
    enum RegisterOperation {
        case signIn
        case signUp
    }
    var header: BasicHeaderModel { RegisterViewUIFactory.getViewHeader(segmentControls.selected) }
    var signInForm: SigninFormModel
    var signUpForm: SignupFormModel
    var segmentControls: SegmentControlModel<RegisterSegmentTypes> = SegmentControlModel(selected: .signIn)

    var isLoading: Bool = false
    var toast: BasicToastModel { dependencies.toastManager.toast }
    private let dependencies: RegisterDependencies
    var coordinator: AuthCoordinator

    init(_ dependecies: RegisterDependencies) {
        self.dependencies = dependecies
        self.coordinator = dependecies.authCoordinator
        self.signInForm = RegisterViewUIFactory.getSignInForm()
        self.signUpForm = RegisterViewUIFactory.getSignUpForm()
        bind()
    }

    func handleTap(for operation: RegisterOperation) {
        Task {
            switch operation {
            case .signIn: await signin()
            case .signUp: await signup()
            }
        }
    }

    private func bind() {
        signInForm.forgetButton.onTap = { [weak self] in
            self?.goToForgotPassword()
        }
    }

    func signup() async {
        isLoading = true
        let displayName = signUpForm.nameField.body.model.text
        let username = signUpForm.emailField.body.model.text.lowercased()
        let email = signUpForm.emailField.body.model.text.lowercased()
        let password = signUpForm.passwordField.body.model.text
        let userInfo = SignUpCredentials(displayName: displayName,
                                         username: username,
                                         email: email,
                                         password: password)
        do {
            let response = try await dependencies.registerUseCase.signUp(userInfo)
            self.goToEmailVerification(for: email)
            print("✅ Signup success:", response)
        } catch {
            dependencies.toastManager.show(message: error.localizedDescription, type: .error)
        }
        isLoading = false
    }

    func signin() async {
        isLoading = true
        let email = signInForm.emailField.body.model.text.lowercased()
        let password = signInForm.passwordField.body.model.text
        let userInfo = SignInCredentials(email: email, password: password)
        do {
            let response = try await dependencies.registerUseCase.signIn(userInfo)
            try dependencies.userSessionUseCase.saveSession(
                token: response.sessionToken,
                userID: response.objectId
            )
            self.dependencies.appState.isAuthenticated = true
            self.goToHome()
        } catch {
            let mapped = ErrorMapper.mapWithCategory(error)
            switch mapped.category {
            case .userNotFound:
                self.goToEmailVerification(for: email)
            default:
                dependencies.toastManager.show(message: mapped.error.localizedDescription, type: .error)
            }
        }
        isLoading = false
    }

    private func goToForgotPassword() {
        dependencies.authCoordinator.navigate(to: .forgotPassword)
    }

    private func goToHome() {
        dependencies.authCoordinator.navigate(to: .home)
    }

    private func goToEmailVerification(for email: String) {
        dependencies.authCoordinator.presnt(screen: .emailVerification(email: email),
                                            onDismiss: { _ in
            Task {
                await self.signin()
            }
        })
    }
}
