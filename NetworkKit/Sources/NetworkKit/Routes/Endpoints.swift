//
//  File.swift
//  NetworkKit
//
//  Created by belal medhat on 21/01/2026.
//

import Foundation
struct Endpoints {
    static let baseURL = "https://grleaf.b4a.io"
    static let functions = "/functions"
    static let perenualBaseUrl = "https://trefle.io/api/v1"
    // MARK: - register
    static let signUp = "/users"
    static let signIn = "/login"
    static let resetPassword = "/requestPasswordReset"
    static let verificationStatus = "/verificationStatus"
    static let verificationRequest = "/verificationEmailRequest"
    // MARK: - plants
    static let plantsList = "/plants"
    static let families = "/families"
}
