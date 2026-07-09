//
//  PlantsFamilyEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 11/06/2026.
//

import Foundation

struct PlantsFamilyEntity: Sendable {
    let data: [FamilyInfoEntity]
    let pagination: PaginationEntity
    let total: Int
}

struct FamilyInfoEntity {
    let id: Int
    let name: String
    let commonName: String?
    let slug: String
    let links: FamilyLinksEntity
    let divisionOrder: DivisionOrderEntity?
}
struct FamilyLinksEntity {
    let divisionOrder: String?
    let genus: String
}
struct DivisionOrderEntity {
    let id: Int
    let name: String
    let slug: String
    let divisionClass: DivisionClassEntity
}

struct DivisionClassEntity {
    let id: Int
    let name: String
    let slug: String
    let division: DivisionEntity
}

struct DivisionEntity {
    let id: Int
    let name: String
    let slug: String
    let subkingdom: SubkingdomEntity
}

struct SubkingdomEntity {
    let id: Int
    let name: String
    let slug: String
    let kingdom: KingdomEntity
}

struct KingdomEntity {
    let id: Int
    let name: String
    let slug: String
}
