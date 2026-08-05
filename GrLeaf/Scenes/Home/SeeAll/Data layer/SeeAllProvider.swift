//
//  SeeAllProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 05/08/2026.
//

import Foundation
import NetworkKit
struct PlantSearchRequest: APIRequest {
    typealias Response = PlantsFeedDTO
    
    let query: PlantsFeedQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { getPath(isSearch: (query.search == nil) || (query.search == "") ? false : true) }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    
    func getQueryItems(from query: PlantsFeedQuery) -> [URLQueryItem] {
        var items: [URLQueryItem] = []
        if let page = query.page {
            items.append(URLQueryItem(name: "page", value: String(page)))
        }
        if let search = query.search {
            items.append(URLQueryItem(name: "q", value: String(search)))
        }
        return items
    }
    
    func getPath(isSearch: Bool) -> String {
        return isSearch ? "/plants/search" : "/plants"
    }
}
struct FamilySearchRequest: APIRequest {
    typealias Response = PlantsFamilyDTO
    
    let query: FamiliesFeedQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { "/families" }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    
    func getQueryItems(from query: FamiliesFeedQuery) -> [URLQueryItem] {
        var items: [URLQueryItem] = []
        if let page = query.page {
            items.append(URLQueryItem(name: "page", value: String(page)))
        }
        if let search = query.search {
            items.append(URLQueryItem(name: "filter[name]", value: search))
        }
        return items
    }
}

protocol SeeAllProvider {
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedDTO
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyDTO
}

struct SeeAllProviderImpl: SeeAllProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedDTO {
        return try await client.send(PlantSearchRequest(query: query))
    }
    
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyDTO {
        return try await client.send(FamilySearchRequest(query: query))
    }
}
