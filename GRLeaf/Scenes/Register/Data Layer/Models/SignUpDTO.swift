//
//  SignUpDTO.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation
struct SignUpDTO: Decodable, Sendable {
    let objectId: String
//    let sessionToken: String?
    let createdAt: String

    func toEntity() -> SignUpEntity {
        SignUpEntity(
            objectId: objectId,
            createdAt: createdAt
        )
    }
}
