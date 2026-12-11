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
    var isLoading: Bool = false
    private var resetTask: Task<Void, Never>? // Using "private var task"
    private var dependencies: ForgotPasswordDependencies
    init(_ dependencies: ForgotPasswordDependencies) {
        emailField = ForgotPasswordUIFactory.getEmailField
        sendButton = ForgotPasswordUIFactory.getSendLinkButton
        self.dependencies = dependencies
    }

    func requestPasswordReset() async {
        resetTask?.cancel()
        isLoading = true
        resetTask = Task {
            do {
                let email = emailField.body.model.text.lowercased()
                let _ = try await dependencies.forgotPasswordUseCase.requestReset(for: email)
                try Task.checkCancellation()
                ToastManager.shared.show(message: "Reset link sent, check your email.", type: .success)
            } catch {
                ToastManager.shared.show(message: error.localizedDescription, type: .error)
            }
            if !Task.isCancelled {
                self.isLoading = false
            }
//            isLoading = false
        }
    }
}
