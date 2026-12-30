//
//  GenusProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//

import Foundation
import NetworkKit
protocol GenusProvider {
    func getGenus(query: SearchQuery) async throws -> GenusDTO
}
struct GenusProviderImpl: GenusProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getGenus(query: SearchQuery) async throws -> GenusDTO {
        return try await client.send(GenusRequest(query: query))
    }
}
