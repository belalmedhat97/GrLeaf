//
//  FavoriteStatusRequest.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import NetworkKit

nonisolated struct FavoriteStatusRequest: APIRequest {
    typealias Response = FavoritesDTO

    let userID: String
    let plantID: String
    let endpoint = APIHost.user.rawValue
    let path = "/classes/Favorites"
    let method: HTTPMethod = .get
    let headers: HTTPHeaders = .init(dictionaryLiteral:
        ("X-Parse-Application-Id", "MeTgYJ8CJzu8BFXSxiy6ya7yEgO2IBw7rG77uQdn"),
        ("X-Parse-REST-API-Key", "1E9R6V97K11KtnJmvsxH1kpuBK7v5HaPsgLnDQ1Z")
    )
    let authentication: AuthenticationMethod = .header(
        key: "X-Parse-Session-Token",
        prefix: ""
    )

    var queryItems: [URLQueryItem] {
        [
            URLQueryItem(name: "where", value: filter),
            URLQueryItem(name: "limit", value: "1")
        ]
    }

    private var filter: String {
        "{\"plantId\":\"\(plantID)\",\"userId\":{\"__type\":\"Pointer\",\"className\":\"_User\",\"objectId\":\"\(userID)\"}}"
    }
}
