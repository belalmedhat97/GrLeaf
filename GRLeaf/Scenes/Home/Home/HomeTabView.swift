//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI
import UIComponentsKit

struct HomeTabView: View {
    @State private var selectedTab: HomeTab = .home
    @State private var viewModel: HomeTabViewModel

    init(_ viewModel: HomeTabViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Pages.Screens.homeTabs(selection: $selectedTab) {
            FeedsView(viewModel.feedsViewModel,
                      factory: viewModel.feedsUIViewFactory)
        } explore: {
            ExploreView(
                viewModel.ExploreViewModel,
                factory: viewModel.exploreUIViewFactory
            )
        } ai: {
            AIView(viewModel.aiViewModel)
        } favorites: {
            FavoritesView(
                viewModel.favoritesViewModel,
                factory: viewModel.feedsUIViewFactory
            )
        } profile: {
            ProfileView(viewModel.profileViewModel)
        }
    }
}

#Preview {
    HomeTabView(HomeTabViewModel(HomeTabDependenciesImpl(appContainer: AppContainer())))
}
