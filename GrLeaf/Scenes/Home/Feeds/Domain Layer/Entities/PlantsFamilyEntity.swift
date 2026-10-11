//
//  PlantsFamilyEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 11/06/2026.
//

import Foundation

struct PlantsFamilyEntity: Hashable {
    let data: [FamilyInfoEntity]
    let pagination: PaginationEntity
    let total: Int
}

struct FamilyInfoEntity: Hashable {
    let id: Int
    let name: String
    let commonName: String?
    let slug: String
    let links: FamilyLinksEntity
    let divisionOrder: DivisionOrderEntity?
    
}
struct FamilyLinksEntity: Hashable {
    let divisionOrder: String?
    let genus: String
}
struct DivisionOrderEntity: Hashable {
    let id: Int
    let name: String
    let slug: String
    let divisionClass: DivisionClassEntity
}

struct DivisionClassEntity: Hashable {
    let id: Int
    let name: String
    let slug: String
    let division: DivisionEntity?
}

struct DivisionEntity: Hashable {
    let id: Int
    let name: String
    let slug: String
    let subkingdom: SubkingdomEntity
}

struct SubkingdomEntity: Hashable {
    let id: Int
    let name: String
    let slug: String
    let kingdom: KingdomEntity
}

struct KingdomEntity: Hashable {
    let id: Int
    let name: String
    let slug: String
}
