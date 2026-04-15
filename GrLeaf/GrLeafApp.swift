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
    private var authCoordinator = AuthCoordinator(router: AuthRouter())
    private var homeCoordinator = HomeCoordinator(router: HomeRouter())
    @State var appState = AppState()
    var body: some Scene {
        WindowGroup {
            let repo1 = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
            let readSessionUseCase = ReadSessionUseCaseImpl(authManagerRepository: repo1)
            RootView(viewModel: .init(authCoordinator: authCoordinator,
                                      homeCoordinator: homeCoordinator,
                                      readSessionUseCase: readSessionUseCase,
                                      appState: appState))
        }
    }
}
