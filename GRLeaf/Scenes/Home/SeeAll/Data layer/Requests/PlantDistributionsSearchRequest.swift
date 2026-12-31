//
//  PlantDistributionsSearchRequest.swift
//  GRLeaf
//
//  Created by belal medhat on 31/12/2026.
//

import NetworkKit
import Foundation

struct PlantDistributionsSearchRequest: APIRequest {
    typealias Response = PlantsDTO
    
    let query: SearchQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { getPath() }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    var zone: String
    func getQueryItems(from query: SearchQuery) -> [URLQueryItem] {
        var items: [URLQueryItem] = []
        items.append(URLQueryItem(name: "page", value: String(query.page)))
        // Append all filter parameters
        if let filterParams = query.filterParams {
            for (key, value) in filterParams {
                items.append(URLQueryItem(name: key, value: value))
            }
        }
        return items
    }
    
    func getPath() -> String {
        "/distributions/\(zone)/plants"
    }
}
