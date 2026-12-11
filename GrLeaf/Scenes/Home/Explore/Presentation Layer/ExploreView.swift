//
//  ExploreView.swift
//  GrLeaf
//
//  Created by belal medhat on 07/09/2026.
//

import SwiftUI
import UIComponentsKit
struct ExploreView: View {
    @Bindable private var viewModel: ExploreViewModel
    private let factory: ExploreUIViewFactory
    @Environment(\.scenePhase) var scenePhase

    init(
        _ viewModel: ExploreViewModel,
        factory: ExploreUIViewFactory
    ) {
        self.viewModel = viewModel
        self.factory = factory
    }
    var body: some View {
        NavigationStack(path: $viewModel.router.explorePath) {
            Pages.Screens.explore(
                viewModel.exploreInformation,
                onSelect: viewModel.handleSelection,
                onSeeAll: viewModel.handleSeeAll
            )
            .uiAlert($viewModel.alert)
            .refreshable {
                await viewModel.refreshContent()
            }
            .task {
                await viewModel.loadScreen()
            }
            .onChange(of: scenePhase) { _, newPhase in
                if newPhase == .active {
                    Task {
                        await viewModel.refreshLocationState()
                    }
                }
            }
            .navigationDestination(for: ExploreRoutes.self) { screen in
                factory.makeScreen(screen)
            }
            .sheet(item: $viewModel.router.sheet) { sheet in
                factory.makeSheet(sheet)
                    .presentationDragIndicator(.visible)
            }
        }
    }
}

#Preview {
    let container = AppContainer()
    ExploreView(
        .init(ExploreDependenciesImpl(appContainer: container)),
        factory: .init(appContainer: container)
    )
}
