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
    
    public func perform<T>(_ service: Service) async throws -> APIResponse<T> {
        try await client.request(service)
    }
}
