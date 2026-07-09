//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI
import NetworkKit
struct HomeTabView: View {
    private var container: AppContainer
    init(container: AppContainer) {
        self.container = container
    }
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                FeedsView(.init(FeedsDependenciesImpl(appContainer: container)))

            }
            Tab("Messages", systemImage: "message") {
                FeedsView(.init(FeedsDependenciesImpl(appContainer: container)))

            }
            Tab("Settings", systemImage: "gear") {
                FeedsView(.init(FeedsDependenciesImpl(appContainer: container)))
            }
        }
    }
}

#Preview {
    HomeTabView(container: AppContainer())
}
