//
//  RegisterViewDataProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation
import NetworkKit

struct SignUpRequest: Encodable, Sendable {
    let displayName: String
    let username: String
    let email: String
    let password: String
}
struct SignInRequest: Encodable, Sendable {
    let email: String
    let password: String
}
protocol RegisterDataProvider {
    func signUp(with info: SignUpRequest) async throws -> SignUpDTO
    func signIn(with info: SignInRequest) async throws -> SignInDTO
}

struct UserSignInRequest: APIRequest {
    typealias Response = SignInDTO

    let endpoint: String = APIHost.user.rawValue
    var path: String { "/login/" }
    let method: HTTPMethod = .post
    let headers: HTTPHeaders = .init(dictionaryLiteral: ("X-Parse-Application-Id",
                                                         "MeTgYJ8CJzu8BFXSxiy6ya7yEgO2IBw7rG77uQdn"),
                                     ("X-Parse-REST-API-Key", "1E9R6V97K11KtnJmvsxH1kpuBK7v5HaPsgLnDQ1Z"))
    let payload: SignInRequest
    var body: RequestBody { .urlEncoded(setPayload(payload)) }

    init(payload: SignInRequest) {
        self.payload = payload
    }
    
    func setPayload(_ info: SignInRequest) -> [String: String] {
        return ["email": info.email, "password": info.password]
    }
}

struct UserSignUpRequest: APIRequest {
    typealias Response = SignUpDTO

    let endpoint: String = APIHost.user.rawValue
    var path: String { "/users/" }
    let method: HTTPMethod = .post
//    let body: RequestBody
//    
//    init(info: SignUpRequest) {
//        self.body = .json(AnyEncodable(info))
//    }
}

struct RegisterDataProviderImpl: RegisterDataProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func signUp(with info: SignUpRequest) async throws -> SignUpDTO {
        return try await client.send(UserSignUpRequest())
    }
    
    func signIn(with info: SignInRequest) async throws -> SignInDTO {
        return try await client.send(UserSignInRequest(payload: info))
    }
}
