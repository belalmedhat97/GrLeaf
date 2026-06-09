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
    @State var appContainer = AppContainer()
    var body: some Scene {
        WindowGroup {
            RootView(.init(RootDependenciesImpl(appState: appContainer.appState)),
                     factory: RootViewFactory(appContainer: appContainer))
        }
    }
}

final class AppContainer: AppDependencies {
    let appState = AppState()
    let authCoordinator: AuthCoordinator
    let homeCoordinator: HomeCoordinator
    let client: NetworkClient

    init() {
        self.authCoordinator = AuthCoordinator(router: AuthRouter())
        self.homeCoordinator = HomeCoordinator(router: HomeRouter())
        self.client = ApiClient()
    }
}
protocol AppDependencies {
    var appState: AppState { get }
    var authCoordinator: AuthCoordinator { get }
    var homeCoordinator: HomeCoordinator { get }
    var client: NetworkClient { get }
}
