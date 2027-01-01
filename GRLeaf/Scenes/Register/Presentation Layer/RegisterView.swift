//
//  RegisterView.swift
//  GrLeaf
//
//  Created by belal medhat on 14/01/2026.
//

import SwiftUI
import UIComponentsKit
struct RegisterView: View {
    @Bindable private var viewModel: RegisterViewModel
    private let factory: RegisterViewUIFactory

    init(_ viewModel: RegisterViewModel,
         factory: RegisterViewUIFactory) {
        self.viewModel = viewModel
        self.factory = factory
    }
    var body: some View {
        NavigationStack(path: $viewModel.coordinator.router.path) {
            Pages.Screens.register(
                header: viewModel.header,
                segments: viewModel.segmentControls,
                signIn: viewModel.signInForm,
                signUp: viewModel.signUpForm,
                onSignIn: { viewModel.handleTap(for: .signIn) },
                onSignUp: { viewModel.handleTap(for: .signUp) }
            )
                .navigationDestination(for: Screens.self) { screen in
                    factory.makeScreen(screen)
                }
                .fullScreenCover(item: $viewModel.coordinator.router.sheet) { sheet in
                    factory.makeSheet(sheet)
                }
                .toast(viewModel.toast)
                .loader(viewModel.isLoading)
        }
        
    }
}

#Preview {
    RegisterView(.init(RegisterDependenciesImpl(appContainer: AppContainer())),
                 factory: RegisterViewUIFactory(appContainer: AppContainer()))
}
