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
    init(_ viewModel: RegisterViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        VStack() {
            Molecules.Headers.basic(viewModel.header)
                .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
            Molecules.SegmentControls.primary(viewModel.segmentControls)
                .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
            switch viewModel.segmentControls.selected {
            case .signIn:
                Organisms.Forms.signIn(viewModel.signInForm)
            case .signUp:
                Organisms.Forms.signUp(viewModel.signUpForm)
            }
        }.padding(Tokens.Layout.padding(.sixteen))
            .loader(viewModel.isLoading)
    }
}

#Preview {
    let client = ApiClient()
    let networkManager = RequestManager(client: client)
    let registerRepo = RegisterRepositoryImpl(provider: networkManager)
    let authRepo = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
    let registerUseCase = RegisterUseCaseImpl(registerRepository: registerRepo)
    let sessionUseCase = CreateSessionUseCaseImpl(authManagerRepository: authRepo)
    let coordinator = AuthRouter()
    RegisterView(.init(registerUseCase: registerUseCase,
                       userSessionUseCase: sessionUseCase, coordinator: AuthCoordinator(router: coordinator), appState: AppState()))
}
