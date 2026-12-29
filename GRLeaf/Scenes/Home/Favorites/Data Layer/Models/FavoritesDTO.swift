//
//  FavoritesDTO.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

nonisolated struct FavoritesDTO: Decodable, Sendable {
    let results: [FavoriteDTO]
    let count: Int?
}

nonisolated struct FavoriteDTO: Decodable, Sendable {
    let objectID: String
    let createdAt: String
    let updatedAt: String
    let family: String?
    let genus: String?
    let year: Int?
    let rank: String?
    let plantID: String
    let imageURL: String?
    let userID: UserPointerDTO

    enum CodingKeys: String, CodingKey {
        case objectID = "objectId"
        case createdAt
        case updatedAt
        case family = "Family"
        case genus = "Genus"
        case year = "Year"
        case rank = "Rank"
        case plantID = "plantId"
        case imageURL = "imageUrl"
        case userID = "userId"
    }
}

nonisolated struct UserPointerDTO: Decodable, Sendable {
    let type: String
    let className: String
    let objectID: String

    enum CodingKeys: String, CodingKey {
        case type = "__type"
        case className
        case objectID = "objectId"
    }
}
