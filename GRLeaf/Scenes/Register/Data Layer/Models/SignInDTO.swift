//
//  SignInDTO.swift
//  GrLeaf
//
//  Created by belal medhat on 02/02/2026.
//

import Foundation
struct SignInDTO: Decodable, Sendable {
    let objectId: String
    let username: String
    let createdAt: String
    let updatedAt: String
    let sessionToken: String

    func toEntity() -> SignInEntity {
        SignInEntity(
            objectId: objectId,
            username: username,
            createdAt: createdAt,
            updatedAt: updatedAt,
            sessionToken: sessionToken
        )
    }
}
