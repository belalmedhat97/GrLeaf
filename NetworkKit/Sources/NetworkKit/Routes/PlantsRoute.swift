//
//  File.swift
//  NetworkKit
//
//  Created by belal medhat on 26/05/2026.
//

import Foundation
public enum PlantsRoute: Service {
    case plant(Int)
    case species(Int)
    case families(Int)
    
    public var baseURL: String {
        switch self {
        case .species(_), .families(_), .plant(_):
            Endpoints.perenualBaseUrl
        }
    }
    
    public var path: String {
        switch self {
        case .plant(let id):
            Endpoints.plantsList + "/\(id)"
        case .species(_):
            Endpoints.plantsList
        case .families(_):
            Endpoints.families
        }
    }
    
    public var method: HTTPMethod {
        switch self {
        case .species(_), .families(_), .plant(_):
                .get
        }
    }
    
    public var headers: [String : String] {
        switch self {
        case .species(_), .families(_), .plant(_):
            return [:]
        }
    }
    
    public var parameters: RequestParams {
        switch self {
        case .plant(_):
                .url(["token": "usr-X8EzbAGpRSHuiDPrX8yUJL_pGJquo9zEAE8hX8BFu5k"])
        case .species(let page), .families(let page):
                .url(["page": page,
                      "token": "usr-X8EzbAGpRSHuiDPrX8yUJL_pGJquo9zEAE8hX8BFu5k"])
        }
    }
}
