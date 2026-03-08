//
//  RegisterViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 14/01/2026.
//

import UIComponentsKit
import Combine
import SwiftUI
@Observable
final class RegisterViewModel {
    var header: BasicHeaderModel { RegisterViewUIFactory.getViewHeader(segmentControls.selected) }
    var signInForm: SigninFormModel
    var signUpForm: SignupFormModel
    var segmentControls: SegmentControlModel<RegisterSegmentTypes> = SegmentControlModel(selected: .signIn)
    private var cancellables = Set<AnyCancellable>()
    private let registerUseCase: RegisterUseCase
    private let userSessionUseCase: UserSessionUseCase
    var coordinator: RootCoordinator?
    init(registerUseCase: RegisterUseCase,
         userSessionUseCase: UserSessionUseCase,
         coordinator: RootCoordinator) {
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
            let username = signUpForm.emailField.body.model.text.lowercased()
            let email = signUpForm.emailField.body.model.text.lowercased()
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
            let email = signInForm.emailField.body.model.text.lowercased()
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
        coordinator?.navigate(to: .forgotPassword)
    }
}

