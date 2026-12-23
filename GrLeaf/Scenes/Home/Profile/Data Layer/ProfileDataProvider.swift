//
//  ProfileDataProvider.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import NetworkKit

struct ProfileUserDTO: Decodable, Sendable {
    let objectId: String
    let username: String
    let email: String?
    let displayName: String?
    let emailVerified: Bool?
}

struct ProfileUpdateDTO: Decodable, Sendable {
    let updatedAt: String
}

private enum ProfileAPI {
    static let headers: HTTPHeaders = .init(dictionaryLiteral:
        ("X-Parse-Application-Id", "MeTgYJ8CJzu8BFXSxiy6ya7yEgO2IBw7rG77uQdn"),
        ("X-Parse-REST-API-Key", "1E9R6V97K11KtnJmvsxH1kpuBK7v5HaPsgLnDQ1Z")
    )
    static let authentication: AuthenticationMethod = .header(
        key: "X-Parse-Session-Token",
        prefix: ""
    )
}

private struct CurrentProfileRequest: APIRequest {
    typealias Response = ProfileUserDTO
    let endpoint = APIHost.user.rawValue
    let path = "/users/me"
    let method: HTTPMethod = .get
    let headers = ProfileAPI.headers
    let authentication = ProfileAPI.authentication
}

private struct UpdateProfileRequest: APIRequest {
    typealias Response = ProfileUpdateDTO
    let endpoint = APIHost.user.rawValue
    let method: HTTPMethod = .put
    let headers = ProfileAPI.headers
    let authentication = ProfileAPI.authentication
    let userID: String
    let field: String
    let value: String

    var path: String { "/users/\(userID)" }
    var body: RequestBody { .json(AnyEncodable([field: value])) }
}

private struct DeleteProfileRequest: APIRequest {
    typealias Response = EmptyResponse
    let endpoint = APIHost.user.rawValue
    let method: HTTPMethod = .delete
    let headers = ProfileAPI.headers
    let authentication = ProfileAPI.authentication
    let userID: String
    var path: String { "/users/\(userID)" }
}

private struct LogOutRequest: APIRequest {
    typealias Response = EmptyResponse
    let endpoint = APIHost.user.rawValue
    let path = "/logout"
    let method: HTTPMethod = .post
    let headers = ProfileAPI.headers
    let authentication = ProfileAPI.authentication
}

protocol ProfileDataProvider {
    func currentUser() async throws -> ProfileUserDTO
    func update(userID: String, field: String, value: String) async throws
    func delete(userID: String) async throws
    func logOut() async throws
}

struct ProfileDataProviderImpl: ProfileDataProvider {
    let client: NetworkClient

    func currentUser() async throws -> ProfileUserDTO {
        try await client.send(CurrentProfileRequest())
    }

    func update(userID: String, field: String, value: String) async throws {
        let _: ProfileUpdateDTO = try await client.send(
            UpdateProfileRequest(userID: userID, field: field, value: value)
        )
    }

    func delete(userID: String) async throws {
        let _: EmptyResponse = try await client.send(DeleteProfileRequest(userID: userID))
    }

    func logOut() async throws {
        let _: EmptyResponse = try await client.send(LogOutRequest())
    }
}
