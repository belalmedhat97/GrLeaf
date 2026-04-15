//
//  SignUpEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation

struct SignUpEntity: Decodable {
    let objectId: String
//    let sessionToken: String?
    let createdAt: String
    init(_ dto: SignUpDTO) {
        self.objectId = dto.objectId
//        self.sessionToken = dto.sessionToken
        self.createdAt = dto.createdAt
    }
}
