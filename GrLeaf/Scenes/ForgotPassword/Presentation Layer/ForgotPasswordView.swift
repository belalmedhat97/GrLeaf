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
        VStack() {
            Molecules.Headers.basic(viewModel.header)
                .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
            VStack(spacing: Tokens.Layout.padding(.thirtyTwo)) {
                Molecules.FormInput.primary(viewModel.emailField)
                Atoms.Buttons.primary(viewModel.sendButton) {
                    Task {
                        await viewModel.requestPasswordReset()
                    }
                }
            }.padding(.top, Tokens.Layout.padding(.thirtyTwo))
            Spacer()
        }
        .padding(Tokens.Layout.padding(.sixteen))
        .toast(ToastManager.shared.toast)
        .loader(viewModel.isLoading)
    }
}

#Preview {
    let container = AppContainer()
    let client = container.client
    ForgotPassword(.init(ForgotPasswordDependenciesImpl(client: client)))
}
