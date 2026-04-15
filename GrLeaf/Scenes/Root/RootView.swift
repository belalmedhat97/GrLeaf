//
//  RootView.swift
//  GrLeaf
//
//  Created by belal medhat on 17/02/2026.
//

import SwiftUI
import NetworkKit

struct RootView: View {
    @Bindable var viewModel: RootViewModel
    
    var body: some View {
        Group {
            switch viewModel.appState.currentFlow {
            case .onboarding:
                viewModel.factory.makeScreen(.onboarding)
            case .auth:
                viewModel.factory.makeScreen(.register)
            case .home:
                viewModel.factory.makeScreen(.home)
            }
        }
        .animation(.default, value: viewModel.appState.currentFlow)
    }
}


#Preview {
    let repo1 = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
    let readSessionUseCase = ReadSessionUseCaseImpl(authManagerRepository: repo1)
    RootView(viewModel: RootViewModel(authCoordinator: AuthCoordinator(router: AuthRouter()),
                                      homeCoordinator: HomeCoordinator(router: HomeRouter()),
                                      readSessionUseCase: readSessionUseCase, appState: AppState()))
}

