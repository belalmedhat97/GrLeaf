//
//  SignInEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 02/02/2026.
//

import Foundation

struct SignInEntity: Decodable {
    let objectId: String
    let username: String
    let createdAt: String
    let updatedAt: String
    let sessionToken: String
    init(_ dto: SignInDTO) {
        self.objectId = dto.objectId
        self.username = dto.username
        self.createdAt = dto.createdAt
        self.updatedAt = dto.updatedAt
        self.sessionToken = dto.sessionToken
    }
}
