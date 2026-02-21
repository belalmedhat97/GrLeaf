//
//  DestinationMapper.swift
//  GrLeaf
//
//  Created by belal medhat on 09/02/2026.
//

import SwiftUI

final class DefaultAuthScreenFactory {
    
    @ViewBuilder
    func build(_ screen: Screens) -> some View {
        switch screen {
            
        case .onboarding:
            let coordinator = Coordinator()
            OnboardingView(viewModel: OnboardingViewModel(coordinator: coordinator))
            
        case .home:
            let coordinator = Coordinator()
            OnboardingView(viewModel: OnboardingViewModel(coordinator: coordinator))
            
        }
    }
    
    @ViewBuilder
        func buildSheet(_ screen: SheetScreens) -> some View {
            switch screen {
            case .forgotPassword:
                let coordinator = Coordinator()
                OnboardingView(viewModel: OnboardingViewModel(coordinator: coordinator))
            }
        }
}
