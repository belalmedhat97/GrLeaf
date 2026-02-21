//
//  RegisterViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 14/01/2026.
//

import Foundation
import UIComponentsKit
import Combine
import NetworkKit
import SwiftUI
@Observable
final class RegisterViewModel {
    var header: RegisterHeaderModel { RegisterViewUIFactory.getViewHeader(segmentControls.selected) }
    var signInForm: SigninFormModel
    var signUpForm: SignupFormModel
    var segmentControls: SegmentControlModel<RegisterSegmentTypes> = SegmentControlModel(selected: .signIn)
    private var cancellables = Set<AnyCancellable>()
    private let registerUseCase: RegisterUseCase
    private let userSessionUseCase: UserSessionUseCase
    private var coordinator: NavigationCoordinator
    init(registerUseCase: RegisterUseCase,
         userSessionUseCase: UserSessionUseCase,
         coordinator: NavigationCoordinator) {
        self.registerUseCase = registerUseCase
        self.userSessionUseCase = userSessionUseCase
        self.signInForm = RegisterViewUIFactory.getSignInForm()
        self.signUpForm = RegisterViewUIFactory.getSignUpForm()
        self.coordinator = coordinator
        bind()
    }
    
    private func handleSignUpTap() {
        Task {
            await signup()
        }
    }
    
    private func handleSignInTap() {
        Task {
            await signin()
        }
    }
    
    private func bind() {
        // 🔗 Connect child → parent
        signInForm.signButton.onTap
            .sink { [weak self] in
                self?.handleSignInTap()
            }
            .store(in: &cancellables)
        
        signUpForm.signButton.onTap
            .sink { [weak self] in
                self?.handleSignUpTap()
            }
            .store(in: &cancellables)
        
        signInForm.forgetButton.onTap
            .sink { [weak self] in
                self?.goToForgotPassword()
            }
            .store(in: &cancellables)
    }
    
    func signup() async {
        do {
            let displayName = signUpForm.nameField.body.model.text
            let username = signUpForm.emailField.body.model.text
            let email = signUpForm.emailField.body.model.text
            let password = signUpForm.passwordField.body.model.text
            let userInfo = SignUpRequest(displayName: displayName,
                                         username: username,
                                         email: email,
                                         password: password)
            let response = try await registerUseCase.signUp(userInfo)
            try userSessionUseCase.saveSession(for: response.sessionToken)
            print("✅ Signup success:", response)
        } catch {
            print("❌ Signup failed:", error)
        }
    }
    
    func signin() async {
        do {
            let email = signInForm.emailField.body.model.text
            let password = signInForm.passwordField.body.model.text
            let userInfo = SignInRequest(email: email, password: password)
            let response = try await registerUseCase.signIn(userInfo)
            try userSessionUseCase.saveSession(for: response.sessionToken)
            print("✅ Signup success:", response)
        } catch {
            print("❌ Signup failed:", error)
        }
    }
    
    func goToForgotPassword() {
        coordinator.presentSheet(.forgotPassword, onDismiss: { _ in })
    }
}

