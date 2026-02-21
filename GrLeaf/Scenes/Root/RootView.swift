//
//  RootView.swift
//  GrLeaf
//
//  Created by belal medhat on 17/02/2026.
//

import SwiftUI
import NetworkKit

struct RootView: View {
    @Environment(Coordinator.self) private var rootCoordinator
    private let factory = AppViewFactory()
    
    var body: some View {
        @Bindable var coordinator = rootCoordinator
        NavigationStack(path: $coordinator.path) {
            factory.makeScreen(.onboarding,
                               coordinator: coordinator)
                .navigationDestination(for: Screens.self) { screen in
                    factory.makeScreen(screen,
                                       coordinator: coordinator)
                }
                .sheet(item: $coordinator.sheet) { sheet in
                    factory.makeSheet(sheet)
                }
        }
    }
}


#Preview {
    RootView()
}


struct AppViewFactory {

    @ViewBuilder
    func makeScreen(_ screen: Screens, coordinator: NavigationCoordinator) -> some View {
        switch screen {
        case .home:
            let nc = ApiClient()
            let rm = RequestManager(client: nc)
            let repo = RegisterRepositoryImpl(provider: rm)
            let repo1 = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
            let useCase = RegisterUseCaseImpl(registerRepository: repo)
            let useSessionCase = UserSessionUseCaseImpl(authManagerRepository: repo1)
            RegisterView(.init(registerUseCase: useCase,
                               userSessionUseCase: useSessionCase, coordinator: coordinator))

        case .onboarding:
            OnboardingView(viewModel: OnboardingViewModel(coordinator: coordinator))
        }
    }

    @ViewBuilder
    func makeSheet(_ sheet: SheetScreens) -> some View {
        switch sheet {
        case .forgotPassword:
            let coordinator = Coordinator()
            OnboardingView(viewModel: OnboardingViewModel(coordinator: coordinator))
        }
    }
}
