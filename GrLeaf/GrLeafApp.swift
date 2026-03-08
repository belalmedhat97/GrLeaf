//
//  GrLeafApp.swift
//  GrLeaf
//
//  Created by belal medhat on 18/12/2025.
//

import SwiftUI
import NetworkKit
@main
struct GrLeafApp: App {
    private var coordinator = RootCoordinator(router: Router())

    var body: some Scene {
        WindowGroup {
            RootView(viewModel: .init(coordinator: coordinator))
        }
    }
}
