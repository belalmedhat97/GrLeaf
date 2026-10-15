//
//  TokenManager.swift
//  GrLeaf
//
//  Created by belal medhat on 09/07/2026.
//

import Foundation
import NetworkKit
enum Keys: String {
    case plant = "usr-X8EzbAGpRSHuiDPrX8yUJL_pGJquo9zEAE8hX8BFu5k"
}
actor TokenManager: TokenProvider {
    let secrets: SecretsManager
    init(secrets: SecretsManager) {
        self.secrets = secrets
    }
    func accessToken() async throws -> String {
        try await secrets.load(for: .userToken)
    }
    
    func accessKey() async throws -> String {
        /// note: api required token to be used as query param
        return Keys.plant.rawValue
    }
}
