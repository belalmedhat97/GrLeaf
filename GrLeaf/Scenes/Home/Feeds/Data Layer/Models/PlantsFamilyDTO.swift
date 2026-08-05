//
//  PlantsFamilyDTO.swift
//  GrLeaf
//
//  Created by belal medhat on 11/06/2026.
//

import Foundation
struct PlantsFamilyDTO: Decodable, Sendable {
    let data: [FamilyInfoDTO]
    let links: PaginationLinksDTO
    let meta: MetaDTO
}

struct FamilyInfoDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let commonName: String?
    let slug: String
    let links: FamilyLinksDTO
    let divisionOrder: DivisionOrderDTO?

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case commonName = "common_name"
        case slug
        case links
        case divisionOrder = "division_order"
    }
}

struct FamilyLinksDTO: Decodable, Sendable {
    let divisionOrder: String?
    let genus: String

    enum CodingKeys: String, CodingKey {
        case divisionOrder = "division_order"
        case genus
    }
}

struct DivisionOrderDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let slug: String
    let links: DivisionOrderLinksDTO
    let divisionClass: DivisionClassDTO

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case slug
        case links
        case divisionClass = "division_class"
    }
}

struct DivisionOrderLinksDTO: Decodable, Sendable {
    let divisionClass: String

    enum CodingKeys: String, CodingKey {
        case divisionClass = "division_class"
    }
}

struct DivisionClassDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let slug: String
    let links: DivisionClassLinksDTO
    let division: DivisionDTO
}

struct DivisionClassLinksDTO: Decodable, Sendable {
    let division: String
}

struct DivisionDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let slug: String
    let links: DivisionLinksDTO
    let subkingdom: SubkingdomDTO
}

struct DivisionLinksDTO: Decodable, Sendable {
    let subkingdom: String
}

struct SubkingdomDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let slug: String
    let links: SubkingdomLinksDTO
    let kingdom: KingdomDTO
}

struct SubkingdomLinksDTO: Decodable, Sendable {
    let kingdom: String
}

struct KingdomDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let slug: String
}

extension PlantsFamilyDTO {
    func toEntity() -> PlantsFamilyEntity {
        PlantsFamilyEntity(
            data: data.map { $0.toEntity() },
            pagination: links.toEntity(),
            total: meta.total
        )
    }
}

extension FamilyInfoDTO {
    func toEntity() -> FamilyInfoEntity {
        FamilyInfoEntity(
            id: id,
            name: name,
            commonName: commonName,
            slug: slug,
            links: links.toEntity(),
            divisionOrder: divisionOrder?.toEntity()
        )
    }
}

extension DivisionOrderDTO {
    func toEntity() -> DivisionOrderEntity {
        DivisionOrderEntity(
            id: id,
            name: name,
            slug: slug,
            divisionClass: divisionClass.toEntity()
        )
    }
}

extension DivisionClassDTO {
    func toEntity() -> DivisionClassEntity {
        DivisionClassEntity(
            id: id,
            name: name,
            slug: slug,
            division: division.toEntity()
        )
    }
}

extension DivisionDTO {
    func toEntity() -> DivisionEntity {
        DivisionEntity(
            id: id,
            name: name,
            slug: slug,
            subkingdom: subkingdom.toEntity()
        )
    }
}

extension SubkingdomDTO {
    func toEntity() -> SubkingdomEntity {
        SubkingdomEntity(
            id: id,
            name: name,
            slug: slug,
            kingdom: kingdom.toEntity()
        )
    }
}

extension KingdomDTO {
    func toEntity() -> KingdomEntity {
        KingdomEntity(
            id: id,
            name: name,
            slug: slug
        )
    }
}
extension FamilyLinksDTO {
    func toEntity() -> FamilyLinksEntity {
        FamilyLinksEntity(divisionOrder: divisionOrder,
                          genus: genus)
    }
}
