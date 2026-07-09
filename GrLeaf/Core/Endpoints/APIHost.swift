//
//  APIHost.swift
//  GrLeaf
//
//  Created by belal medhat on 03/07/2026.
//

import Foundation
import NetworkKit
enum APIHost: String {
    case user
    case plant
}
struct APIEnvironmentBuilder: APIEnvironment {
    func url(for endpoint: String) -> URL? {
        guard let host = APIHost(rawValue: endpoint) else { return nil }
            switch host {
            case .user:
                return URL(string: "https://grleaf.b4a.io/")!
            case .plant:
                return URL(string: "https://trefle.io/api/v1/")!
            }
    }
}
