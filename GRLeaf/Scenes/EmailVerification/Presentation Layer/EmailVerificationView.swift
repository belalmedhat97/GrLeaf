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
        ScrollView {
            VStack(spacing: Tokens.Layout.size(.twentyFour)) {
                Molecules.Headers.basic(EmailVerificationViewUIFactory.getViewHeader())
                Atoms.Labels.primary(.init(text: viewModel.email, style: .body))
                    .padding()
                    .background(Tokens.Colors.Backgrounds.lightGreen).clipShape(Capsule())
                Molecules.Lists.info(EmailVerificationViewUIFactory.getInfoList())
                    .padding()
                    .background(RoundedRectangle(cornerRadius: Tokens.Layout.radius(.sixteen))
                        .stroke(Color(Tokens.Colors.Borders.lightGray), lineWidth: 1))
                VStack(spacing: Tokens.Layout.size(.twelve)) {
                    Atoms.Buttons.primary(viewModel.openEmailButton) {
                        viewModel.openEmailApp()
                    }
                    Atoms.Buttons.primary(viewModel.resendButton) {
                        viewModel.resendVerification()
                    }
                }
                .padding(.bottom)
            }
            .padding(.all, Tokens.Layout.size(.twentyFour))
        }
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
