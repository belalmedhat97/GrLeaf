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
struct ForgotPasswordRequest: APIRequest {
    
    typealias Response = EmptyResponse
    
    let endpoint: String = APIHost.user.rawValue
    var path: String { return "/requestPasswordReset" }
    let method: HTTPMethod = .post
    let email: String
    init(email: String) {
        self.email = email
    }
}

struct ForgotPasswordDataProviderImpl: ForgotPasswordDataProvider {
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    func reset(for email: String) async throws -> Void {
        let response : EmptyResponse = try await client.send(ForgotPasswordRequest(email: email))
        return
//        switch response {
//        case .success:
//            return
//        case .failure(let error):
//            throw ErrorMapper.map(error)
//        }
        
        
    }
}
