//
//  OnboardingUIViewFactory.swift
//  GrLeaf
//
//  Created by belal medhat on 09/04/2026.
//

import SwiftUI
import NetworkKit
struct OnboardingUIViewFactory {
    
    private let appContainer: AppContainer
    init(appContainer: AppContainer) {
        self.appContainer = appContainer
    }
    
    @ViewBuilder
    func makeScreen(_ screen: Screens) -> some View {
        switch screen {
        case .auth:
            RegisterView(.init(RegisterDependenciesImpl(appContainer: appContainer)), factory: RegisterViewUIFactory(appContainer: appContainer))
        case .onboarding:
            OnboardingView(.init(OnboardingDependenciesImpl(appState: appContainer.appState)),
                           factory: self)
        case .forgotPassword:
            let client = ApiClient()
            let networkManager = RequestManager(client: client)
            let registerRepo = ForgotPasswordRepositoryImpl(provider: networkManager)
            let forgotPasswordUseCase = ForgotPasswordUseCaseImpl(forgotPasswordRepository: registerRepo)
            ForgotPassword(.init(forgotPasswordUseCase: forgotPasswordUseCase))
            
        case .home:
            let client = ApiClient()
            let networkManager = RequestManager(client: client)
            let repo = PlantsFeedRepositoryImpl(provider: networkManager)
            let useCase = PlantsFeedUseCaseImpl(plantsFeedRepository: repo)
            FeedsView(.init(plantsFeedsUseCase: useCase))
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
            let viewModel = EmailVerificationViewModel(coordinator: appContainer.authCoordinator,
                                                       emailVerificationUseCase: verificationUseCase,
                                                       email: email)
            EmailVerificationView(viewModel)
        }
    }
}
