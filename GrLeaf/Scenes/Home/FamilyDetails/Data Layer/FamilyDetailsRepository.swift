//
//  FamilyDetailsRepository.swift
//  GrLeaf
//
//  Created by Assistant on 29/06/2026.
//  Maintained by belal medhat.
//

import Foundation

protocol FamilyDetailsRepository {
    func getPlantsInFamily(by name: String) async throws -> PlantsDTO
}

// MARK: - Implementation
final class FamilyDetailsRepositoryImpl: FamilyDetailsRepository {
    
    private let provider: FamilyDetailsProvider
    init(provider: FamilyDetailsProvider) {
        self.provider = provider
    }
    
    func getPlantsInFamily(by name: String) async throws -> PlantsDTO {
        let response = try await provider.getPlantsForFamily(by: name)
        return response
    }
}
