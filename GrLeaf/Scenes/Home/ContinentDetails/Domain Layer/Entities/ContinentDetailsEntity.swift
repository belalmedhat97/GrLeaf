//
//  ContinentDetailsEntity.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

struct ContinentCountryEntity: Identifiable, Sendable {
    let id: String
    let name: String
    let distributionCodes: [String]
}

struct ContinentPlantsEntity: Sendable {
    let plants: [PlantEntity]
    let total: Int
}
