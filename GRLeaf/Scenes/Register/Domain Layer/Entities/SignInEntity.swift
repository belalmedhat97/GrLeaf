//
//  SignInEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 02/02/2026.
//

import Foundation

struct SignInEntity: Equatable, Sendable {
    let objectId: String
    let username: String
    let createdAt: String
    let updatedAt: String
    let sessionToken: String
}
