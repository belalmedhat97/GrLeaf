//
//  PlantsFeedProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
import NetworkKit
protocol PlantsFeedProvider {
    func getPlants(page: Int) async throws -> PlantsFeedDTO
    func getFamilies(page: Int) async throws -> PlantsFamilyDTO
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
}
extension RequestManager: PlantsFeedProvider {
    
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
    {
        let response: APIResponse<PlantDetailsDTO> = try await perform(PlantsRoute.plant(id))
        switch response {
        case .success(let dto):
            return dto
        case .failure(let error):
            throw ErrorMapper.map(error)
        }
    }
    
    func getPlants(page: Int) async throws -> PlantsFeedDTO
    {
        let response: APIResponse<PlantsFeedDTO> = try await perform(PlantsRoute.species(page))
        switch response {
        case .success(let dto):
            return dto
        case .failure(let error):
            throw ErrorMapper.map(error)
        }
    }
    
    func getFamilies(page: Int) async throws -> PlantsFamilyDTO
    {
        let response: APIResponse<PlantsFamilyDTO> = try await perform(PlantsRoute.families(page))
        switch response {
        case .success(let dto):
            return dto
        case .failure(let error):
            throw ErrorMapper.map(error)
        }
    }
}
