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
    let headers: HTTPHeaders = .init(dictionaryLiteral:
        ("X-Parse-Application-Id", "MeTgYJ8CJzu8BFXSxiy6ya7yEgO2IBw7rG77uQdn"),
        ("X-Parse-REST-API-Key", "1E9R6V97K11KtnJmvsxH1kpuBK7v5HaPsgLnDQ1Z"),
        ("Content-Type", "application/json")
    )
    let authentication: AuthenticationMethod = .header(
        key: "X-Parse-Session-Token",
        prefix: ""
    )

    var body: RequestBody {
        .json(AnyEncodable(favorite))
    }
}
