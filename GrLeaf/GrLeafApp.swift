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
    let tabRouter: MainTabViewRouter

    init() {
        self.authCoordinator = AuthCoordinator(router: AuthRouter())
        self.homeCoordinator = HomeCoordinator(router: HomeRouter())
        let enviroment = APIEnvironmentBuilder()
        let loggerInterceptor = LoggerInterceptor(logger: ConsoleLogger())
        let authenticationManager = AuthenticationManagerImpl(tokenProvider: TokenManager(secrets: SecretsManagerImpl(key: .userToken)))
        self.client = ApiClient(builder: URLRequestBuilder(environment: enviroment),
                                authentication: authenticationManager,
                                interceptors: [loggerInterceptor])
        self.tabRouter = MainTabViewRouter()
    }
}
protocol AppDependencies {
    var appState: AppState { get }
    var authCoordinator: AuthCoordinator { get }
    var homeCoordinator: HomeCoordinator { get }
    var client: NetworkClient { get }
    var tabRouter: MainTabViewRouter { get }
}
