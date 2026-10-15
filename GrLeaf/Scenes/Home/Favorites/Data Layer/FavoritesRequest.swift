import Foundation
import NetworkKit

nonisolated struct FavoritesRequest: APIRequest {
    typealias Response = FavoritesDTO

    let userID: String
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
        [URLQueryItem(name: "where", value: userPointerFilter)]
    }

    private var userPointerFilter: String {
        "{\"userId\":{\"__type\":\"Pointer\",\"className\":\"_User\",\"objectId\":\"\(userID)\"}}"
    }
}
