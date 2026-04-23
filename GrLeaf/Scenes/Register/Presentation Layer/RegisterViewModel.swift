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
    private let userSessionUseCase: CreateSessionUseCase
    var coordinator: AuthCoordinator
    private var appState: AppState
    var isLoading: Bool = false
    var factory: RegisterViewUIFactory
    var toast: BasicToastModel

    init(registerUseCase: RegisterUseCase,
         userSessionUseCase: CreateSessionUseCase,
         coordinator: AuthCoordinator,
         factory: RegisterViewUIFactory,
         appState: AppState) {
        self.registerUseCase = registerUseCase
        self.userSessionUseCase = userSessionUseCase
        self.signInForm = RegisterViewUIFactory.getSignInForm()
        self.signUpForm = RegisterViewUIFactory.getSignUpForm()
        self.coordinator = coordinator
        self.factory = factory
        self.appState = appState
        self.toast = .init()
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
        isLoading = true
        let displayName = signUpForm.nameField.body.model.text
        let username = signUpForm.emailField.body.model.text.lowercased()
        let email = signUpForm.emailField.body.model.text.lowercased()
        let password = signUpForm.passwordField.body.model.text
        let userInfo = SignUpRequest(displayName: displayName,
                                     username: username,
                                     email: email,
                                     password: password)
        do {
            let response = try await registerUseCase.signUp(userInfo)
            self.goToEmailVerification(for: email)
            print("✅ Signup success:", response)
        } catch {
            showToast(message: error.localizedDescription, type: .error)
        }
        isLoading = false
    }
    
    func signin() async {
        isLoading = true
        let email = signInForm.emailField.body.model.text.lowercased()
        let password = signInForm.passwordField.body.model.text
        let userInfo = SignInRequest(email: email, password: password)
        do {
            let response = try await registerUseCase.signIn(userInfo)
            try userSessionUseCase.saveSession(for: response.sessionToken)
            self.appState.isAuthenticated = true
            self.goToHome()
        } catch {
            let _ = ErrorMapper.map(error)
            switch ErrorMapper.category {
            case .userNotFound:
                self.goToEmailVerification(for: email)
            default:
                showToast(message: error.localizedDescription, type: .error)
                break
            }
        }
        isLoading = false
    }
    
    private func goToForgotPassword() {
        coordinator.navigate(to: .forgotPassword)
    }
    
    private func goToHome() {
        coordinator.navigate(to: .home)
    }
    
    private func goToEmailVerification(for email: String) {
        coordinator.presnt(screen: .emailVerification(email: email),
                            onDismiss: { 
            Task {
                await self.signin()
            }
        })
    }
    
    private func showToast(message: String, type: ToastType) {
        toast.set(text: message, type: type)
        toast.isShowing = true

        Task {
            try? await Task.sleep(nanoseconds: 2_000_000_000)

            await MainActor.run {
                self.toast.isShowing = false
            }
        }
    }
}

