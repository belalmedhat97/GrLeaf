//
//  RegisterViewDataProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation
import NetworkKit

struct SignUpRequest: Encodable {
    let displayName: String
    let username: String
    let email: String
    let password: String
}
struct SignInRequest: Encodable {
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
}

struct UserSignUpRequest: APIRequest {
    typealias Response = SignUpDTO

    let endpoint: String = APIHost.user.rawValue
    var path: String { "/users/" }
    let method: HTTPMethod = .post
}

struct RegisterDataProviderImpl: RegisterDataProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func signUp(with info: SignUpRequest) async throws -> SignUpDTO {
        let paramters = ["displayName": info.displayName,
                         "username": info.username,
                         "email": info.email,
                         "password": info.password]
        return try await client.send(UserSignUpRequest())
//        switch response {
//        case .success(let dto):
//            return dto
//        case .failure(let error):
//            throw ErrorMapper.map(error)
//        }
        }
    
    func signIn(with info: SignInRequest) async throws -> SignInDTO {
        let paramters = ["email": info.email,
                         "password": info.password]
        return  try await client.send(UserSignInRequest())
    }
}
