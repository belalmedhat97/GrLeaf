//
//  RootViewFactory.swift
//  GrLeaf
//
//  Created by belal medhat on 26/02/2026.
//

import SwiftUI
import NetworkKit
@MainActor
struct RootViewFactory {
    let coordinator: RootCoordinator

    @ViewBuilder
    func makeScreen(_ screen: Screens) -> some View {
        switch screen {
        case .register:
            let nc = ApiClient()
            let rm = RequestManager(client: nc)
            let repo = RegisterRepositoryImpl(provider: rm)
            let repo1 = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
            let useCase = RegisterUseCaseImpl(registerRepository: repo)
            let useSessionCase = UserSessionUseCaseImpl(authManagerRepository: repo1)
            RegisterView(.init(registerUseCase: useCase,
                               userSessionUseCase: useSessionCase,
                               coordinator: coordinator))

        case .onboarding:
            OnboardingView(viewModel: OnboardingViewModel(coordinator: coordinator))
            
        case .forgotPassword:
            let client = ApiClient()
            let networkManager = RequestManager(client: client)
            let registerRepo = ForgotPasswordRepositoryImpl(provider: networkManager)
            let forgotPasswordUseCase = ForgotPasswordUseCaseImpl(forgotPasswordRepository: registerRepo)
            let coordinator = Router()
            ForgotPassword(.init(forgotPasswordUseCase: forgotPasswordUseCase))
        }
    }

    @ViewBuilder
    func makeSheet(_ sheet: SheetScreens) -> some View {
        switch sheet {
        case .forgotPassword:
            let router = Router()
            OnboardingView(viewModel: OnboardingViewModel(coordinator: RootCoordinator(router: router)))
        }
    }
}
