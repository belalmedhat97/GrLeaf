//
//  RegisterView.swift
//  GrLeaf
//
//  Created by belal medhat on 14/01/2026.
//

import SwiftUI
import UIComponentsKit
import NetworkKit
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
            VStack() {
                Molecules.Headers.basic(viewModel.header)
                    .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
                Molecules.SegmentControls.primary(viewModel.segmentControls)
                    .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
                switch viewModel.segmentControls.selected {
                case .signIn:
                    Organisms.Forms.signIn(viewModel.signInForm, onTapSignIn: {
                        viewModel.handleTap(for: .signIn)
                    })
                case .signUp:
                    Organisms.Forms.signUp(viewModel.signUpForm, onTapSignUp: {
                        viewModel.handleTap(for: .signUp)
                    })
                }
            }.padding(Tokens.Layout.padding(.sixteen))
                .navigationDestination(for: Screens.self) { screen in
                    factory.makeScreen(screen)
                }
                .fullScreenCover(item: $viewModel.coordinator.router.sheet) { sheet in
                    factory.makeSheet(sheet)
                }
                .toast(ToastManager.shared.toast)
                .loader(viewModel.isLoading)
        }
        
    }
}

#Preview {
    RegisterView(.init(RegisterDependenciesImpl(appContainer: AppContainer())),
                 factory: RegisterViewUIFactory(appContainer: AppContainer()))
}
