//
//  NetworkAttributes.swift
//  NetworkKit
//
//  Created by belal medhat on 19/01/2026.
//

import Foundation

public enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

public enum HeaderKeys: String {
    case applicationId = "X-Parse-Application-Id"
    case apiKey = "X-Parse-REST-API-Key"
    case contentType = "Content-Type"
    case sessionToken = "X-Parse-Session-Token"
}
public enum HeaderValues: String {
    case contentType = "application/json"
    enum Secrets: String {
        case appId = "MeTgYJ8CJzu8BFXSxiy6ya7yEgO2IBw7rG77uQdn"
        case apiKey = "1E9R6V97K11KtnJmvsxH1kpuBK7v5HaPsgLnDQ1Z"
    }
}

public enum RequestParams {
    case body([String: Any])
    case url([String: Any])
    case none
}

public protocol Service {
    var baseURL: String { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String] { get }
    var parameters: RequestParams { get }
}

public enum NetworkError: Error, Sendable {
    case invalidResponse
    case decodingFailed
    case clientError(Int)
    case serverError(Int)
    case unauthorized
    case unknown
}

public struct RetryPolicy : Sendable {
    let maxRetries: Int
    let retryDelay: TimeInterval
    
    public static let `default` = RetryPolicy(
        maxRetries: 2,
        retryDelay: 1
    )
}


extension Service {
    
    public var urlRequest: URLRequest {
        guard let base = URL(string: baseURL) else {
            fatalError("Invalid base URL")
        }
        
        var request = URLRequest(url: base.appendingPathComponent(path))
        request.httpMethod = method.rawValue
        request.allHTTPHeaderFields = headers
        
        switch parameters {
        case .body(let params):
            request.httpBody = try? JSONSerialization.data(withJSONObject: params)
            
        case .url(let params):
            var components = URLComponents(
                url: base.appendingPathComponent(path),
                resolvingAgainstBaseURL: false
            )
            components?.queryItems = params.map {
                URLQueryItem(name: $0.key, value: "\($0.value)")
            }
            request.url = components?.url
            
        case .none:
            break
        }
        
        return request
    }
}
