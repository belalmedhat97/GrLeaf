import Foundation
import NetworkKit

struct PlantsByGenusRequest: APIRequest {
    typealias Response = PlantsDTO

    let query: SearchQuery
    let genus: String
    let endpoint: String = APIHost.plant.rawValue
    var path: String { "/genus/\(genus.lowercased())/plants" }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")

    var queryItems: [URLQueryItem] {
        var items = [URLQueryItem(name: "page", value: String(query.page))]
        for (key, value) in query.filterParams ?? [:] {
            items.append(URLQueryItem(name: key, value: value))
        }
        return items
    }
}
