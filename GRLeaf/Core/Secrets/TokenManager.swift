//
//  TokenManager.swift
//  GrLeaf
//
//  Created by belal medhat on 09/07/2026.
//

import Foundation
import NetworkKit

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
        return try Keys.plant()
    }
}
