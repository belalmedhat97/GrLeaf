//
//  PlantsFeedProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
import NetworkKit
//struct SignUpRequest: Encodable {
//    let displayName: String
//    let username: String
//    let email: String
//    let password: String
//}
//struct SignInRequest: Encodable {
//    let email: String
//    let password: String
//}
protocol PlantsFeedProvider {
    func getPlants() async throws -> PlantsFeedDTO
}
extension RequestManager: PlantsFeedProvider {
    func getPlants() async throws -> PlantsFeedDTO
    {
        let response: APIResponse<PlantsFeedDTO> = try await perform(PlantsRoute.species)
        switch response {
        case .success(let dto):
            return dto
        case .failure(let error):
            throw ErrorMapper.map(error)
        }
    }
}
