//
//  GrLeafApp.swift
//  GrLeaf
//
//  Created by belal medhat on 18/12/2025.
//

import SwiftUI
import NetworkKit
import UIComponentsKit
@main
struct GrLeafApp: App {
    @State var appContainer = AppContainer()

    init() {
        Tokens.Typographies.registerFonts()
    }

    var body: some Scene {
        WindowGroup {
            RootView(.init(RootDependenciesImpl(appState: appContainer.appState)),
                     factory: RootViewFactory(appContainer: appContainer))
                .alertHost(appContainer.alertManager)
        }
    }
}

final class AppContainer: AppDependencies {
    let appState = AppState()
    let alertManager = AlertManager()
    let toastManager = ToastManager()
    let authCoordinator: AuthCoordinator
    let homeCoordinator: HomeCoordinator
    let client: NetworkClient
    let tabRouter: MainTabViewRouter

    init() {
        self.authCoordinator = AuthCoordinator(router: AuthRouter())
        self.homeCoordinator = HomeCoordinator(router: HomeRouter())
        let enviroment = APIEnvironmentBuilder()
        let loggerInterceptor = LoggerInterceptor(logger: ConsoleLogger())
        let authenticationManager = AuthenticationManagerImpl(tokenProvider: TokenManager(secrets: SecretsManagerImpl()))
        self.client = ApiClient(builder: URLRequestBuilder(environment: enviroment),
                                authentication: authenticationManager,
                                interceptors: [loggerInterceptor])
        self.tabRouter = MainTabViewRouter()
    }
}
protocol AppDependencies {
    var appState: AppState { get }
    var alertManager: AlertManager { get }
    var toastManager: ToastManager { get }
    var authCoordinator: AuthCoordinator { get }
    var homeCoordinator: HomeCoordinator { get }
    var client: NetworkClient { get }
    var tabRouter: MainTabViewRouter { get }
}
