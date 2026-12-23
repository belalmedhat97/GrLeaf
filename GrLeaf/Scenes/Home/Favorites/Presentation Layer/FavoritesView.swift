//
//  FavoritesView.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import SwiftUI
import UIComponentsKit

struct FavoritesView: View {
    @State private var viewModel: FavoritesViewModel
    private let factory: FeedsUIViewFactory

    init(
        _ viewModel: FavoritesViewModel,
        factory: FeedsUIViewFactory
    ) {
        self.viewModel = viewModel
        self.factory = factory
    }

    var body: some View {
        NavigationStack(path: $viewModel.router.favoritesPath) {
            Pages.Screens.favorites(
                viewModel.pageModel,
                onSelectPlant: viewModel.openPlant,
                onLoadMore: viewModel.loadMoreIfNeeded
            )
            .task {
                await viewModel.loadIfNeeded()
            }
            .refreshable {
                await viewModel.refresh()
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
    FavoritesView(
        .init(FavoritesDependenciesImpl(appContainer: container)),
        factory: .init(appContainer: container)
    )
}
