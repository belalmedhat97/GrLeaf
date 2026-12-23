//
//  ContinentDetailsProvider.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import NetworkKit

protocol ContinentDetailsProvider {
    func getLevel4Regions() throws -> [TDWGFeature]
    func getPlants(distributionCode: String) async throws -> PlantsDTO
}

struct ContinentDetailsProviderImpl: ContinentDetailsProvider {
    private let client: NetworkClient

    init(client: NetworkClient) {
        self.client = client
    }

    func getLevel4Regions() throws -> [TDWGFeature] {
        try TDWGResourceLoader.load(level: 4)
    }

    func getPlants(distributionCode: String) async throws -> PlantsDTO {
        try await client.send(
            PlantDistributionsSearchRequest(
                query: .init(page: 1),
                zone: distributionCode
            )
        )
    }
}
