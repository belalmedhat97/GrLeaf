//
//  OnboardingView.swift
//  GrLeaf
//
//  Created by belal medhat on 19/12/2025.
//

import SwiftUI
import UIComponentsKit
struct OnboardingView: View {
    @Bindable private var viewModel: OnboardingViewModel
    private let factory: OnboardingUIViewFactory

    init(_ viewModel: OnboardingViewModel,
         factory: OnboardingUIViewFactory) {
        self.viewModel = viewModel
        self.factory = factory
    }
    var body: some View {
        NavigationStack(path: $viewModel.coordinator.router.path) {
            Pages.Screens.onboarding(
                image: viewModel.normalImageModel,
                badge: viewModel.roundedImageModel,
                title: viewModel.primarylabelModel,
                subtitle: viewModel.secondarylabelModel,
                button: viewModel.buttonModel,
                onContinue: viewModel.handleButtonTap
            )
            .navigationDestination(for: Screens.self) { screen in
                factory.makeScreen(screen)
            }
            .fullScreenCover(item: $viewModel.coordinator.router.sheet) { sheet in
                factory.makeSheet(sheet)
            }
        }
    }
}

#Preview {
    OnboardingView(OnboardingViewModel(OnboardingDependenciesImpl(appState: AppState())), factory: OnboardingUIViewFactory(appContainer: AppContainer()))
}
