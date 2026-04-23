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
    var toast: BasicToastModel
    var coordinator: AuthCoordinator
    var isLoading: Bool = false

    private var resendTask: Task<Void, Never>? // Using "private var task"
    private var checkTask: Task<Void, Never>? // Using "private var task"
    
    private var cancellables = Set<AnyCancellable>()
    
    init(coordinator: AuthCoordinator, emailVerificationUseCase: EmailVerificationUseCase, email: String) {
        self.coordinator = coordinator
        self.email = email
        self.emailVerificationUseCase = emailVerificationUseCase
        sendButton = EmailVerificationViewUIFactory.getEmailButton(.sendEmail)
        openEmailButton = EmailVerificationViewUIFactory.getEmailButton(.openEmailApp)
        toast = .init()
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
        isLoading = true
        resendTask?.cancel()
        resendTask = Task {
            do {
                let _ = try await emailVerificationUseCase.requestVerification(for: email)
                showToast(message: "Reset link sent, check your email.", type: .success)
            } catch {
                showToast(message: error.localizedDescription, type: .error)
            }
            isLoading = false
        }
    }
    
    func checkStatus() {
        resendTask?.cancel()
        resendTask = Task {
            do {
                let response = try await emailVerificationUseCase.checkStatus(for: email)
                guard response.result.emailVerified else { return }
                showToast(message: "Your email was verified successfully", type: .success)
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
