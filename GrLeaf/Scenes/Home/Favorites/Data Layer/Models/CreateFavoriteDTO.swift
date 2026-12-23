//
//  CreateFavoriteDTO.swift
//  GrLeaf
//
//  Created by belal medhat.
//

nonisolated struct CreateFavoriteDTO: Encodable, Sendable {
    let family: String
    let genus: String
    let year: Int?
    let rank: String
    let plantID: String
    let imageURL: String
    let userID: CreateFavoriteUserPointerDTO

    enum CodingKeys: String, CodingKey {
        case family = "Family"
        case genus = "Genus"
        case year = "Year"
        case rank = "Rank"
        case plantID = "plantId"
        case imageURL = "imageUrl"
        case userID = "userId"
    }
}

nonisolated struct CreateFavoriteUserPointerDTO: Encodable, Sendable {
    let type = "Pointer"
    let className = "_User"
    let objectID: String

    enum CodingKeys: String, CodingKey {
        case type = "__type"
        case className
        case objectID = "objectId"
    }
}
