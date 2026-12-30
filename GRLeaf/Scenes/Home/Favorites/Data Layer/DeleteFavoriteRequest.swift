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
    let headers: HTTPHeaders = Keys.back4AppHeaders()
    let authentication: AuthenticationMethod = .header(
        key: "X-Parse-Session-Token",
        prefix: ""
    )

    var path: String {
        "/classes/Favorites/\(objectID)"
    }
}
