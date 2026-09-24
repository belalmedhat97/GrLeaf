//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI
import NetworkKit
struct HomeTabView: View {
    @State var viewModel: HomeTabViewModel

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
                    ExploreView(.init(ExploreDependeciesImpl(appContainer: AppContainer())))
                }
                Tab("Settings", systemImage: "gear") {
                    EmptyView()
                }
            }
    }
}

#Preview {
    HomeTabView(HomeTabViewModel(HomeTabDependenciesImpl(appContainer: AppContainer())))
}
