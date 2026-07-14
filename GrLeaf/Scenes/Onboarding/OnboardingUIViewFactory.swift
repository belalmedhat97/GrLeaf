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
            ForgotPassword(.init(ForgotPasswordDependenciesImpl(appContainer: appContainer)))
        case .home:
            HomeTabView(.init(HomeTabDependenciesImpl(appContainer: appContainer)),
                        factory: HomeTabViewUIFactory(appContainer: appContainer))
        }
    }

    @ViewBuilder
    func makeSheet(_ sheet: Sheets) -> some View {
        switch sheet {
        case .emailVerification(let email):
            let repository = EmailVerificationRepositoryImpl(provider: EmailVerificationDataProviderImpl(client: appContainer.client))
            let verificationUseCase = EmailVerificationUseCaseImpl(repository: repository)
            let viewModel = EmailVerificationViewModel(coordinator: appContainer.authCoordinator,
                                                       emailVerificationUseCase: verificationUseCase,
                                                       email: email)
            EmailVerificationView(viewModel)
        }
    }
}
