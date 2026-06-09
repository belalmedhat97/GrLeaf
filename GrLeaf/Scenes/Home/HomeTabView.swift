//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI
import NetworkKit
struct HomeTabView: View {
    private var container: AppContainer = AppContainer()
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                FeedsView(.init(FeedsDependenciesImpl(client: container.client)))

            }
            Tab("Messages", systemImage: "message") {
                FeedsView(.init(FeedsDependenciesImpl(client: container.client)))

            }
            // You can use integers:
            Tab("Settings", systemImage: "gear") {
                FeedsView(.init(FeedsDependenciesImpl(client: container.client)))

            }
        }
    }
}

#Preview {
    HomeTabView()
}
