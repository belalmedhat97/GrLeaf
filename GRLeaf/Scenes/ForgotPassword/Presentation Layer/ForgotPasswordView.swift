//
//  ForgotPassword.swift
//  GrLeaf
//
//  Created by belal medhat on 02/03/2026.
//

import SwiftUI
import UIComponentsKit
struct ForgotPassword: View {
    @Bindable private var viewModel: ForgotPasswordViewModel
    init(_ viewModel: ForgotPasswordViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Pages.Screens.forgotPassword(
            header: viewModel.header,
            emailField: viewModel.emailField,
            sendButton: viewModel.sendButton
        ) {
            Task { await viewModel.requestPasswordReset() }
        }
        .toast(viewModel.toast)
        .loader(viewModel.isLoading)
    }
}

#Preview {
    let container: AppDependencies = AppContainer()
    ForgotPassword(.init(ForgotPasswordDependenciesImpl(appContainer: container)))
}
