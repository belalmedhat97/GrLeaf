//
//  FeedsView.swift
//  GrLeaf
//
//  Created by belal medhat on 25/03/2026.
//

import SwiftUI
import UIComponentsKit

struct FeedsView: View {
    @State private var viewModel: FeedsViewModel
    @State private var factory: FeedsUIViewFactory

    init(
        _ viewModel: FeedsViewModel,
        factory: FeedsUIViewFactory
    ) {
        self.viewModel = viewModel
        self.factory = factory
    }

    var body: some View {
        NavigationStack(path: $viewModel.router.path) {
            Pages.Screens.feeds(
                viewModel.feedsInformation,
                onSelectPlant: { viewModel.openDetails(.plant, for: $0) },
                onSelectFamily: { viewModel.openDetails(.family, for: $0.id) },
                onSeeAllPlants: { viewModel.openSeeAll(for: .plant) },
                onSeeAllFamilies: { viewModel.openSeeAll(for: .family) }
            )
            .toast(ToastManager.shared.toast)
            .refreshable {
                await viewModel.loadFeeds()
            }
            .task {
                viewModel.loadFeedsIfNeeded()
            }
            .navigationDestination(for: FeedsRoutes.self) { screen in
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
    FeedsView(
        .init(FeedsDependenciesImpl(appContainer: container)),
        factory: FeedsUIViewFactory(appContainer: container)
    )
}
