//
//  DeleteFavoriteRequest.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import NetworkKit

nonisolated struct DeleteFavoriteRequest: APIRequest {
    typealias Response = EmptyResponse

    let objectID: String
    let endpoint = APIHost.user.rawValue
    let method: HTTPMethod = .delete
    let headers: HTTPHeaders = .init(dictionaryLiteral:
        ("X-Parse-Application-Id", "MeTgYJ8CJzu8BFXSxiy6ya7yEgO2IBw7rG77uQdn"),
        ("X-Parse-REST-API-Key", "1E9R6V97K11KtnJmvsxH1kpuBK7v5HaPsgLnDQ1Z")
    )
    let authentication: AuthenticationMethod = .header(
        key: "X-Parse-Session-Token",
        prefix: ""
    )

    var path: String {
        "/classes/Favorites/\(objectID)"
    }
}
