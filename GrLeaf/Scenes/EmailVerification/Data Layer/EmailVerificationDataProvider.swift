//
//  EmailVerificationDataProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 19/03/2026.
//

import Foundation
import NetworkKit
protocol EmailVerificationDataProvider: Sendable {
    func getStatus(for email: String) async throws -> EmailVerificationDTO
    func sendVerification(for email: String) async throws -> Void
}

struct EmailVerificationRequest: APIRequest {    
    typealias Response = EmailVerificationDTO
    
    let endpoint: String = APIHost.user.rawValue
    var path: String { return "/verificationEmailRequest" }
    let method: HTTPMethod = .post
    let email: String
    let authentication: AuthenticationMethod = .none
    init(email: String) {
        self.email = email
    }
}

struct SendVerificationRequest: APIRequest {
    typealias Response = EmptyResponse
    
    let endpoint: String = APIHost.user.rawValue
    var path: String { return "/functions/verificationStatus" }
    let method: HTTPMethod = .post
    let headers: HTTPHeaders = .init()
    let authentication: AuthenticationMethod = .none
    let email: String
    init(email: String) {
        self.email = email
    }
}

struct EmailVerificationDataProviderImpl: EmailVerificationDataProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    func getStatus(for email: String) async throws -> EmailVerificationDTO {
        let response: EmailVerificationDTO = try await client.send(EmailVerificationRequest(email: email))
        return response
    }
    
    func sendVerification(for email: String) async throws -> Void {
        let _: EmptyResponse = try await client.send(SendVerificationRequest(email: email))
        return
    }
    
}
