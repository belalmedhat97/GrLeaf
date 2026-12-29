//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI
import UIComponentsKit
struct HomeTabView: View {
    @State private var viewModel: HomeTabViewModel

    init(_ viewModel: HomeTabViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
            TabView {
                Tab("Home", systemImage: "house") {
                    FeedsView(viewModel.feedsViewModel,
                              factory: viewModel.feedsUIViewFactory)
                }
                Tab("Explore", systemImage: "magnifyingglass") {
                    ExploreView(
                        viewModel.ExploreViewModel,
                        factory: viewModel.exploreUIViewFactory
                    )
                }
                Tab("AI", systemImage: "sparkles") {
                    AIView(viewModel.aiViewModel)
                }
                Tab("Favorites", systemImage: "heart") {
                    FavoritesView(
                        viewModel.favoritesViewModel,
                        factory: viewModel.feedsUIViewFactory
                    )
                }
                Tab("Profile", systemImage: "person.fill") {
                    ProfileView(viewModel.profileViewModel)
                }
            }.tint(Tokens.Colors.Backgrounds.darkGreen)
    }
}

#Preview {
    HomeTabView(HomeTabViewModel(HomeTabDependenciesImpl(appContainer: AppContainer())))
}
