//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI

struct HomeTabView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                FeedsView()
            }
            Tab("Messages", systemImage: "message") {
                FeedsView()
            }
            // You can use integers:
            Tab("Settings", systemImage: "gear") {
                FeedsView()
            }
        }
    }
}

#Preview {
    HomeTabView()
}
