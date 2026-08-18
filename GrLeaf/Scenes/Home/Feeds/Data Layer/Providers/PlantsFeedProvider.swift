//
//  PlantsFeedProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
import NetworkKit
protocol PlantsFeedProvider {
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedDTO
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyDTO
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
}
struct PlantDetailsRequest: APIRequest {
    typealias Response = PlantDetailsDTO

    let endpoint: String = APIHost.plant.rawValue
    var path: String { "/plants/\(id)" }
    let method: HTTPMethod = .get
    let id: Int
    var queryItems: [URLQueryItem] { [URLQueryItem(name: "token", value: "usr-X8EzbAGpRSHuiDPrX8yUJL_pGJquo9zEAE8hX8BFu5k")] }

}

struct PlantsFeedRequest: APIRequest {
    typealias Response = PlantsFeedDTO
    
    let query: PlantsFeedQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { "/plants" }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    
    func getQueryItems(from query: PlantsFeedQuery) -> [URLQueryItem] {
         var items: [URLQueryItem] = []
         if let name = query.id {
            items.append(URLQueryItem(name: "id", value: name))
        }
            items.append(URLQueryItem(name: "page", value: String(query.page)))
        return items
    }
}

struct PlantsFamilyRequest: APIRequest {
    typealias Response = PlantsFamilyDTO
    
    let query: FamiliesFeedQuery
    let endpoint: String = APIHost.plant.rawValue
    var path: String { "/families" }
    let method: HTTPMethod = .get
    let authentication: AuthenticationMethod = .query(parameterName: "token")
    var queryItems: [URLQueryItem] { getQueryItems(from: query) }
    
    func getQueryItems(from query: FamiliesFeedQuery) -> [URLQueryItem] {
         var items: [URLQueryItem] = []
         if let name = query.id {
            items.append(URLQueryItem(name: "id", value: name))
        }
        if let page = query.page {
            items.append(URLQueryItem(name: "page", value: String(page)))
        }
        return items
    }
}
struct PlantsFeedProviderImpl: PlantsFeedProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO {
        return try await client.send(PlantDetailsRequest(id: id))
    }
    
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedDTO {
        return try await client.send(PlantsFeedRequest(query: query))
    }
    
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyDTO {
        return try await client.send(PlantsFamilyRequest(query: query))
    }
}
struct PlantsFeedQuery {
    let id: String?
    var page: Int
    var search: String?
    var filterParams: [String: String]?
    init(id: String? = nil,
         page: Int = 1,
         search: String? = nil,
         filterParams: [String: String]? = nil) {
        self.id = id
        self.page = page
        self.search = search
        self.filterParams = filterParams
    }
}

struct FamiliesFeedQuery {
    let id: String?
    let page: String?
    let search: String?
    let filterParams: [String: String]?
    init(id: String? = nil,
         page: String? = nil,
         search: String? = nil,
         filterParams: [String: String]? = nil) {
        self.id = id
        self.page = page
        self.search = search
        self.filterParams = filterParams
    }
}
