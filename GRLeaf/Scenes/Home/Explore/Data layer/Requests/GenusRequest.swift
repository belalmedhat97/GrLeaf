//
//  GenusRequest.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//

import Foundation
import NetworkKit
struct GenusRequest: APIRequest {
    typealias Response = GenusDTO
    
    let query: SearchQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { "/genus" }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    
    func getQueryItems(from query: SearchQuery) -> [URLQueryItem] {
         var items: [URLQueryItem] = []
         if let name = query.id {
            items.append(URLQueryItem(name: "id", value: name))
        }
            items.append(URLQueryItem(name: "page", value: String(query.page)))
        // Append all filter parameters
        if let filterParams = query.filterParams {
            for (key, value) in filterParams {
                items.append(URLQueryItem(name: key, value: value))
            }
        }
        return items
    }
}
