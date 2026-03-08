//
//  ResetPasswordDataProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 03/03/2026.
//

import Foundation
import NetworkKit
protocol ForgotPasswordDataProvider {
    func reset(for email: String) async throws -> Void
}
extension RequestManager: ForgotPasswordDataProvider {
    func reset(for email: String) async throws -> Void {
        return try await perform(ForgotPasswordRoute.reset(email))
    }
}
