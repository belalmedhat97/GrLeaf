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
    
    private let appContainer: AppContainer
    init(appContainer: AppContainer) {
        self.appContainer = appContainer
    }
    
    @ViewBuilder
    func makeScreen(_ screen: AppState.AppFlow) -> some View {
        switch screen {
        case .auth:
            RegisterView(.init(RegisterDependenciesImpl(appContainer: appContainer)),
                         factory: RegisterViewUIFactory(appContainer: appContainer))
        case .onboarding:
            OnboardingView(.init(OnboardingDependenciesImpl(appState: appContainer.appState)),
                           factory: OnboardingUIViewFactory(appContainer: appContainer))
        case .home:
            HomeTabView(.init(HomeTabDependenciesImpl(appContainer: appContainer)),
                        factory: HomeTabViewUIFactory(appContainer: appContainer))
        }
    }
}
