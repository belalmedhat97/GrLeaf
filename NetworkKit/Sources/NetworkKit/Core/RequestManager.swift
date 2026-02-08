//
//  RequestManager.swift
//  NetworkKit
//
//  Created by belal medhat on 20/01/2026.
//

import Foundation
public final class RequestManager {
    
    private let client: NetworkClient
    
    public init(client: NetworkClient) {
        self.client = client
    }
    
    public func perform<T: Decodable>(_ service: Service) async throws -> T {
        try await client.request(service)
    }
}
