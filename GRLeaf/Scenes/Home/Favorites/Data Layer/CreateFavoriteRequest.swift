//
//  CreateFavoriteRequest.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import NetworkKit

nonisolated struct CreateFavoriteRequest: APIRequest {
    typealias Response = CreateFavoriteResponseDTO

    let favorite: CreateFavoriteDTO
    let endpoint = APIHost.user.rawValue
    let path = "/classes/Favorites"
    let method: HTTPMethod = .post
    let headers: HTTPHeaders = Keys.back4AppHeaders(json: true)
    let authentication: AuthenticationMethod = .header(
        key: "X-Parse-Session-Token",
        prefix: ""
    )

    var body: RequestBody {
        .json(AnyEncodable(favorite))
    }
}
