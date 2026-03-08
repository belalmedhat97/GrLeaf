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
        NavigationStack(path: $viewModel.coordinator.router.path) {
            viewModel.getScreen(.register)
                .navigationDestination(for: Screens.self) { screen in
                    viewModel.getScreen(screen)
                }
                .sheet(item: $viewModel.coordinator.router.sheet) { sheet in
                    viewModel.getScreen(.onboarding)
                }
        }
    }
}


#Preview {
    RootView(viewModel: RootViewModel(coordinator: RootCoordinator(router: Router())))
}

