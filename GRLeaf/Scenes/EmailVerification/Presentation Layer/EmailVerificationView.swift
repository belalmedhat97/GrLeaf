//
//  EmailVerificationView.swift
//  GrLeaf
//
//  Created by belal medhat on 14/03/2026.
//

import SwiftUI
import UIComponentsKit

struct EmailVerificationView: View {
    @Bindable var viewModel: EmailVerificationViewModel
    @Environment(\.scenePhase) var scenePhase

    init(_ viewModel: EmailVerificationViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Pages.Screens.emailVerification(
            header: EmailVerificationViewUIFactory.getViewHeader(),
            email: viewModel.email,
            info: EmailVerificationViewUIFactory.getInfoList(),
            openEmailButton: viewModel.openEmailButton,
            resendButton: viewModel.resendButton,
            openEmailApp: viewModel.openEmailApp,
            resendVerification: viewModel.resendVerification
        )
        .toast(viewModel.toast)
        .loader(viewModel.isLoading)
        .onChange(of: scenePhase) { _, newPhase in
            viewModel.handleScenePhase(newPhase)
        }
    }
}

private struct PreviewEmailVerificationUseCase: EmailVerificationUseCase {
    func checkStatus(for email: String) async throws -> EmailVerificationEntity {
        EmailVerificationEntity(result: EmailVerificationResultEntity(exists: true, emailVerified: false))
    }

    func requestVerification(for email: String) async throws {}
}

private struct PreviewEmailVerificationDependencies: EmailVerificationDependencies {
    let coordinator = AuthCoordinator(router: AuthRouter())
    let emailVerificationUseCase: EmailVerificationUseCase = PreviewEmailVerificationUseCase()
    let toastManager = ToastManager()
    let email = "preview@example.com"
}

#Preview {
    EmailVerificationView(EmailVerificationViewModel(PreviewEmailVerificationDependencies()))
}
