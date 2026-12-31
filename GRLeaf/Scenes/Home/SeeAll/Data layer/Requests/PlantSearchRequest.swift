//
//  PlantSearchRequest.swift
//  GRLeaf
//
//  Created by belal medhat on 31/12/2026.
//

import NetworkKit
import Foundation

struct PlantSearchRequest: APIRequest {
    typealias Response = PlantsDTO
    
    let query: SearchQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { getPath(isSearch: (query.search == nil) || (query.search == "") ? false : true) }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    
    func getQueryItems(from query: SearchQuery) -> [URLQueryItem] {
        var items: [URLQueryItem] = []
            items.append(URLQueryItem(name: "page", value: String(query.page)))
        if let search = query.search {
            items.append(URLQueryItem(name: "q", value: String(search)))
        }
        // Append all filter parameters
        if let filterParams = query.filterParams {
            for (key, value) in filterParams {
                items.append(URLQueryItem(name: key, value: value))
            }
        }
        return items
    }
    
    func getPath(isSearch: Bool) -> String {
        return isSearch ? "/plants/search" : "/plants"
    }
}
