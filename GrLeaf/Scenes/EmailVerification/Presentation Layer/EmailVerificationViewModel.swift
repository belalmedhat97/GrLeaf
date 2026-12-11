//
//  EmailVerificationViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 17/03/2026.
//

import UIComponentsKit
import Foundation
import UIKit
import SwiftUI
@Observable
final class EmailVerificationViewModel {
    @ObservationIgnored
    let email: String
    @ObservationIgnored
    let emailVerificationUseCase: EmailVerificationUseCase
    @ObservationIgnored
    let resendButton: BasicButtonModel
    @ObservationIgnored
    let openEmailButton: BasicButtonModel
    var coordinator: AuthCoordinator
    var isLoading: Bool = false

    private var resendTask: Task<Void, Never>? // Using "private var task"
    private var checkTask: Task<Void, Never>? // Using "private var task"
    
    
    init(coordinator: AuthCoordinator, emailVerificationUseCase: EmailVerificationUseCase, email: String) {
        self.coordinator = coordinator
        self.email = email
        self.emailVerificationUseCase = emailVerificationUseCase
        resendButton = EmailVerificationViewUIFactory.getEmailButton(.sendEmail)
        openEmailButton = EmailVerificationViewUIFactory.getEmailButton(.openEmailApp)
    }
    
    func resendVerification() {
        resendTask?.cancel()
        isLoading = true
        resendTask = Task {
            do {
                let _ = try await emailVerificationUseCase.requestVerification(for: email)
                try Task.checkCancellation()
                ToastManager.shared.show(message: "Reset link sent, check your email.", type: .success)
            } catch {
                ToastManager.shared.show(message: error.localizedDescription, type: .error)
            }
            if !Task.isCancelled {
                isLoading = false
            }
        }
    }
    
    func checkStatus() {
        checkTask?.cancel()
        isLoading = true
        checkTask = Task {
            do {
                let response = try await emailVerificationUseCase.checkStatus(for: email)
                guard response.result.emailVerified else { return }
                try Task.checkCancellation()
                ToastManager.shared.show(message: "Your email was verified successfully", type: .success)
                self.coordinator.dismiss()
                print("go to home screen")
            } catch {
                print(error)
            }
            print("Checking verification status...")
            if !Task.isCancelled {
                isLoading = false
            }
        }
    }
    
    
    func openEmailApp() {
        if let url = URL(string: "message://") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        }
    }
    
    private func stopChecks() {
        checkTask?.cancel()
        checkTask = nil
    }
    
    private func stopResend() {
        resendTask?.cancel()
        resendTask = nil
    }
    
    func cancelTasks() {
        stopChecks()
        stopResend()
    }
    
    func handleScenePhase(_ phase: ScenePhase) {
            switch phase {
            case .active:
                self.checkStatus()
            case .background:
                self.cancelTasks()
            default:
                break
            }
        }
}
