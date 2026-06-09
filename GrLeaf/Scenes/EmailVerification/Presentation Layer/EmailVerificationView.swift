//
//  EmailVerificationView.swift
//  GrLeaf
//
//  Created by belal medhat on 14/03/2026.
//

import SwiftUI
import UIComponentsKit
import NetworkKit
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
        .toast(ToastManager.shared.toast)
        .loader(viewModel.isLoading)
        .onChange(of: scenePhase) { _, newPhase in
            viewModel.handleScenePhase(newPhase)
        }
    }
}

#Preview {
    let client = ApiClient()
    let networkManager = RequestManager(client: client)
    let repository = EmailVerificationRepositoryImpl(provider: networkManager)
    let verificationUseCase = EmailVerificationUseCaseImpl(repository: repository)
    EmailVerificationView(.init(coordinator: AuthCoordinator(router: AuthRouter()), emailVerificationUseCase: verificationUseCase,                                email: "belal1997medhatt@gmail.con"))
}
