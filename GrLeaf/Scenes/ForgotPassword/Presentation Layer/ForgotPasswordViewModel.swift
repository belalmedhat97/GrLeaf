//
//  ForgotPasswordViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 02/03/2026.
//

import Foundation
import UIComponentsKit
@Observable
final class ForgotPasswordViewModel {
    var header: BasicHeaderModel { ForgotPasswordUIFactory.getViewHeader }
    var emailField: FormInputFieldModel
    var sendButton: BasicButtonModel
    var toast: BasicToastModel
    private let forgotPasswordUseCase: ForgotPasswordUseCase
    var isLoading: Bool = false

    init(forgotPasswordUseCase: ForgotPasswordUseCase) {
        emailField = ForgotPasswordUIFactory.getEmailField
        sendButton = ForgotPasswordUIFactory.getSendLinkButton
        toast = .init()
        self.forgotPasswordUseCase = forgotPasswordUseCase
    }

    
    func requestPasswordReset() async {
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
