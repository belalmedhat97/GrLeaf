//
//  ContinentDetailsProvider.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import NetworkKit

protocol ContinentDetailsProvider {
    func getLevel4Regions() async throws -> [TDWGFeature]
    func getPlants(distributionCode: String) async throws -> PlantsDTO
}

struct ContinentDetailsProviderImpl: ContinentDetailsProvider {
    private let loader = TDWGResourceLoader(level: 4)
    private let client: NetworkClient

    init(client: NetworkClient) {
        self.client = client
    }

    func getLevel4Regions() async throws -> [TDWGFeature] {
        try await loader.features()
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
