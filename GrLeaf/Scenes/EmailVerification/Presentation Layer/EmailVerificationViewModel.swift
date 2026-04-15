//
//  EmailVerificationViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 17/03/2026.
//

import UIComponentsKit
import Combine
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
    let sendButton: BasicButtonModel
    @ObservationIgnored
    let openEmailButton: BasicButtonModel
    var toast: BasicToastModel?
    var coordinator: AuthCoordinator

    private var resendTask: Task<Void, Never>? // Using "private var task"
    private var checkTask: Task<Void, Never>? // Using "private var task"
    
    private var cancellables = Set<AnyCancellable>()
    
    init(coordinator: AuthCoordinator, emailVerificationUseCase: EmailVerificationUseCase, email: String) {
        self.coordinator = coordinator
        self.email = email
        self.emailVerificationUseCase = emailVerificationUseCase
        sendButton = EmailVerificationViewUIFactory.getEmailButton(.sendEmail)
        openEmailButton = EmailVerificationViewUIFactory.getEmailButton(.openEmailApp)
        self.bind()
    }
    
    private func bind() {
        // 🔗 Connect child → parent
        sendButton.onTap
            .sink { [weak self] in
                guard let self = self else { return }
                self.resendVerification()
            }
            .store(in: &cancellables)
        
        // 🔗 Connect child → parent
        openEmailButton.onTap
            .sink { [weak self] in
                guard let self = self else { return }
                self.openEmailApp()
            }
            .store(in: &cancellables)
    }
    
    private func resendVerification() {
        resendTask?.cancel()
        resendTask = Task {
            do {
                let _ = try await emailVerificationUseCase.requestVerification(for: email)
                self.toast = EmailVerificationViewUIFactory.buildToast(message: "Reset link sent, check your email.", type: .success)
                self.toast?.isShowing = true
            } catch {
                self.toast = EmailVerificationViewUIFactory.buildToast(message: error.localizedDescription, type: .error)
                self.toast?.isShowing = true
            }
        }
        
        
    }
    
    func checkStatus() {
        resendTask?.cancel()
        resendTask = Task {
            do {
                let response = try await emailVerificationUseCase.checkStatus(for: email)
                guard response.result.emailVerified else { return }
                self.toast = EmailVerificationViewUIFactory.buildToast(message: "Your email was verified successfully", type: .success)
                self.coordinator.dismiss()
                print("go to home screen")
            } catch {
                print(error)
            }
            print("Checking verification status...")
        }
    }
    
    
    private func openEmailApp() {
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
