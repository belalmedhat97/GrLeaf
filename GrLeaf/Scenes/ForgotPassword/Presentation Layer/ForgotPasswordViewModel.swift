//
//  ForgotPasswordViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 02/03/2026.
//

import Foundation
import UIComponentsKit
import Combine
@Observable
final class ForgotPasswordViewModel {
    var header: BasicHeaderModel { ForgotPasswordUIFactory.getViewHeader }
    var emailField: FormInputFieldModel
    var sendButton: BasicButtonModel
    var toast: BasicToastModel
    private let forgotPasswordUseCase: ForgotPasswordUseCase
    private var cancellables = Set<AnyCancellable>()
    var isLoading: Bool = false

    init(forgotPasswordUseCase: ForgotPasswordUseCase) {
        emailField = ForgotPasswordUIFactory.getEmailField
        sendButton = ForgotPasswordUIFactory.getSendLinkButton
        toast = .init()
        self.forgotPasswordUseCase = forgotPasswordUseCase
        bind()
    }
    private func bind() {
        // 🔗 Connect child → parent
        sendButton.onTap
            .sink { [weak self] in
                guard let self = self else { return }
                Task {
                    await self.requestPasswordReset()
                }
            }
            .store(in: &cancellables)
    }
    
    private func requestPasswordReset() async {
        isLoading = true
        do {
            let email = emailField.body.model.text.lowercased()
            let _ = try await forgotPasswordUseCase.requestReset(for: email)
            showToast(message: "Reset link sent, check your email.", type: .success)
        } catch {
            showToast(message: error.localizedDescription, type: .error)
        }
        isLoading = false 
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
