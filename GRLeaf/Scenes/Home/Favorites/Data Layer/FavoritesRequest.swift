//
//  FavoritesRequest.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import NetworkKit

nonisolated struct FavoritesRequest: APIRequest {
    typealias Response = FavoritesDTO

    let userID: String
    let page: Int
    let pageSize: Int
    let endpoint = "user"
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
            URLQueryItem(name: "where", value: userPointerFilter),
            URLQueryItem(name: "limit", value: String(pageSize)),
            URLQueryItem(name: "skip", value: String(page * pageSize)),
            URLQueryItem(name: "count", value: "1"),
            URLQueryItem(name: "order", value: "-createdAt")
        ]
    }

    private var userPointerFilter: String {
        "{\"userId\":{\"__type\":\"Pointer\",\"className\":\"_User\",\"objectId\":\"\(userID)\"}}"
    }
}
