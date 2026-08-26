//
//  FamilyDetailsProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 10/07/2026.
//

import Foundation
import NetworkKit
protocol FamilyDetailsProvider {
    func getPlantsForFamily(by name: String) async throws -> PlantsFeedDTO
}
struct FamilyDetailsProviderImpl: FamilyDetailsProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getPlantsForFamily(by name: String) async throws -> PlantsFeedDTO {
        return try await client.send(PlantsFeedRequest(query: .init(filterParams: ["filter[family_name]": name])))
    }
}
