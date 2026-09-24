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

struct FamilySearchRequest: APIRequest {
    typealias Response = PlantsFamilyDTO
    
    let query: SearchQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { "/families" }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    
    func getQueryItems(from query: SearchQuery) -> [URLQueryItem] {
        var items: [URLQueryItem] = []
        items.append(URLQueryItem(name: "page", value: String(query.page)))
        if let search = query.search {
            items.append(URLQueryItem(name: "filter[name]", value: search))
        }
        // Append all filter parameters
        if let filterParams = query.filterParams {
            for (key, value) in filterParams {
                items.append(URLQueryItem(name: key, value: value))
            }
        }
        return items
    }
}

protocol SeeAllProvider {
    func getPlants(query: SearchQuery) async throws -> PlantsFeedDTO
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyDTO
    func getGenus(query: SearchQuery) async throws -> GenusDTO
}

struct SeeAllProviderImpl: SeeAllProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getPlants(query: SearchQuery) async throws -> PlantsFeedDTO {
        return try await client.send(PlantSearchRequest(query: query))
    }
    
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyDTO {
        return try await client.send(FamilySearchRequest(query: query))
    }
    
    func getGenus(query: SearchQuery) async throws -> GenusDTO {
        return try await client.send(GenusRequest(query: query))
    }
}
