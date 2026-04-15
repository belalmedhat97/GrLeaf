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
    // MARK: - register
    static let signUp = "/users"
    static let signIn = "/login"
    static let resetPassword = "/requestPasswordReset"
    static let verificationStatus = "/verificationStatus"
    static let verificationRequest = "/verificationEmailRequest"
}
