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
    let headers: HTTPHeaders = Keys.back4AppHeaders()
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
