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
    var body: some Scene {
        WindowGroup {
            let nc = ApiClient()
            let rm = RequestManager(client: nc)
            let repo = RegisterRepositoryImpl(provider: rm)
            let repo1 = AuthManagerRepositoryImpl(manager: SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken)))
            let useCase = RegisterUseCaseImpl(registerRepository: repo)
            let useSessionCase = UserSessionUseCaseImpl(authManagerRepository: repo1)
            RegisterView(.init(registerUseCase: useCase,
                               userSessionUseCase: useSessionCase))
        }
    }
}
