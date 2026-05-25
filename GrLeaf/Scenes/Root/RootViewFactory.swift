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
    let authCoordinator: AuthCoordinator
    let homeCoordinator: HomeCoordinator
    var appState: AppState

    init(authCoordinator: AuthCoordinator,
         homeCoordinator: HomeCoordinator,
         appState: AppState) {
        self.authCoordinator = authCoordinator
        self.homeCoordinator = homeCoordinator
        self.appState = appState
    }
    @ViewBuilder
    func makeScreen(_ screen: Screens) -> some View {
        switch screen {
        case .register:
            let nc = ApiClient()
            let rm = RequestManager(client: nc)
            let repo = RegisterRepositoryImpl(provider: rm)
            let repo1 = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
            let useCase = RegisterUseCaseImpl(registerRepository: repo)
            let useSessionCase = CreateSessionUseCaseImpl(authManagerRepository: repo1)
            RegisterView(.init(registerUseCase: useCase,
                               userSessionUseCase: useSessionCase,
                               coordinator: authCoordinator,
                               factory: RegisterViewUIFactory(authCoordinator: AuthCoordinator(router: AuthRouter())),
                               appState: appState))

        case .onboarding:
            OnboardingView(viewModel: OnboardingViewModel(coordinator: authCoordinator,
                                                          factory: OnboardingUIViewFactory(authCoordinator: authCoordinator)))
            
        case .forgotPassword:
            let client = ApiClient()
            let networkManager = RequestManager(client: client)
            let registerRepo = ForgotPasswordRepositoryImpl(provider: networkManager)
            let forgotPasswordUseCase = ForgotPasswordUseCaseImpl(forgotPasswordRepository: registerRepo)
            ForgotPassword(.init(forgotPasswordUseCase: forgotPasswordUseCase))
        case .home:
            FeedsView()
        }
    }

    @ViewBuilder
    func makeSheet(_ sheet: Sheets) -> some View {
        switch sheet {
        case .emailVerification(let email):
            let client = ApiClient()
            let networkManager = RequestManager(client: client)
            let repository = EmailVerificationRepositoryImpl(provider: networkManager)
            let verificationUseCase = EmailVerificationUseCaseImpl(repository: repository)
            let viewModel = EmailVerificationViewModel(coordinator: authCoordinator,
                                                       emailVerificationUseCase: verificationUseCase,
                                                       email: email)
            EmailVerificationView(viewModel)
        }
    }
}
