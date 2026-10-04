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
    @Environment(\.scenePhase) var scenePhase

    init(_ viewModel: ExploreViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Pages.Screens.explore(viewModel.exploreInformation)
            .uiAlert($viewModel.alert)
            .task {
                await viewModel.loadScreen()
        }.onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                Task {
                    await viewModel.refreshLocationState()
                }
            }
        }
    }
}

#Preview {
    let container = AppContainer()
    ExploreView(.init(ExploreDependenciesImpl(appContainer: container)))
}
