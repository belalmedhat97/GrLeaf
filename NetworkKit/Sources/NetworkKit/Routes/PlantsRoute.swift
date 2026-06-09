//
//  File.swift
//  NetworkKit
//
//  Created by belal medhat on 26/05/2026.
//

import Foundation
public enum PlantsRoute: Service {
    case species
    
    public var baseURL: String {
        switch self {
        case .species:
            Endpoints.perenualBaseUrl
        }
    }
    
    public var path: String {
        switch self {
        case .species:
            Endpoints.plantsList
        }
    }
    
    public var method: HTTPMethod {
        switch self {
        case .species:
                .get
        }
    }
    
    public var headers: [String : String] {
        switch self {
        case .species:
            return [:]
        }
    }
    
    public var parameters: RequestParams {
        switch self {
        case .species:
                .url(["token": "usr-X8EzbAGpRSHuiDPrX8yUJL_pGJquo9zEAE8hX8BFu5k"])
        }
    }
}
