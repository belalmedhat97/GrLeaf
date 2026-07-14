//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI
import NetworkKit
struct HomeTabView: View {
    @Bindable var viewModel: HomeTabViewModel
    private let factory: HomeTabViewUIFactory

    init(_ viewModel: HomeTabViewModel,
         factory: HomeTabViewUIFactory) {
        self.viewModel = viewModel
        self.factory = factory
    }
    var body: some View {
        NavigationStack(path: $viewModel.router.path) {
            TabView {
                Tab("Home", systemImage: "house") {
                    FeedsView(viewModel.feedsViewModel,
                              factory: viewModel.feedsUIViewFactory)
                }
                Tab("Messages", systemImage: "message") {
                    EmptyView()
                }
                Tab("Settings", systemImage: "gear") {
                    EmptyView()
                }
            }
            .navigationDestination(for: FeedsRoutes.self) { screen in
                factory.makeScreen(screen)
            }
            .fullScreenCover(item: $viewModel.router.sheet) { sheet in
                factory.makeSheet(sheet)
            }
        }
    }
}

#Preview {
    HomeTabView(HomeTabViewModel(HomeTabDependenciesImpl(appContainer: AppContainer())), factory: HomeTabViewUIFactory(appContainer: AppContainer()))
}
