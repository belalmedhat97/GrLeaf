//
//  ApiClient.swift
//  NetworkKit
//
//  Created by belal medhat on 20/01/2026.
//

import Foundation

public protocol NetworkClient {
    func request<T>(_ service: Service) async throws -> T
}

public final class ApiClient: NetworkClient {
    private let session: URLSession
    private let retryPolicy: RetryPolicy
    private let authManager: AuthManager
    private let logger: NetworkLogger
    
    public init(timeout: TimeInterval = 30,
                retryPolicy: RetryPolicy = .default,
                authManager: AuthManager = AuthManagerImpl(tokenManager: TokenManagerImpl()),
                logger: NetworkLogger = NetworkLoggerImpl()) {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = timeout
        config.timeoutIntervalForResource = timeout
        self.session = URLSession(configuration: config)
        self.retryPolicy = retryPolicy
        self.authManager = authManager
        self.logger = logger
    }
    
    public func request<T>(_ service: Service) async throws -> T {
        var request = service.urlRequest
        if let token = authManager.accessToken {
            request.setValue("\(token)", forHTTPHeaderField: HeaderKeys.sessionToken.rawValue)
        }
        logger.logRequest(request)
        var attempt = 0
        
        while true {
            do {
                let (data, response) = try await session.data(for: request)
                guard let http = response as? HTTPURLResponse else {
                    throw NetworkError.invalidResponse
                }
                logger.logResponse(http, data: data)
                switch http.statusCode {
                case 200..<300:
                    return try decode(data: data, response: http)
                case 401:
                    try? authManager.invalidateSession()
                    throw NetworkError.unauthorized
                case 400..<500:
                    throw NetworkError.clientError(http.statusCode)
                case 500..<600:
                    throw NetworkError.serverError(http.statusCode)
                default:
                    throw NetworkError.unknown
                }
            } catch {
                logger.logError(error)
                if attempt < retryPolicy.maxRetries {
                    attempt += 1
                    try await Task.sleep(
                        nanoseconds: UInt64(retryPolicy.retryDelay * 1_000_000_000)
                    )
                    continue
                }
                throw error
            }
        }
    }
}
private extension ApiClient {
    
    func decode<T>(
        data: Data,
        response: HTTPURLResponse
    ) throws -> T {
        
        // 1️⃣ Void (empty success)
        if T.self == Void.self {
            return () as! T
        }
        
        // 2️⃣ Raw Data
        if T.self == Data.self {
            return data as! T
        }
        
        // 3️⃣ String
        if T.self == String.self {
            guard let string = String(data: data, encoding: .utf8) else {
                throw NetworkError.decodingFailed
            }
            return string as! T
        }
        
        // 4️⃣ Base64 → Data
        if T.self == Data.self,
           let string = String(data: data, encoding: .utf8),
           let base64 = Data(base64Encoded: string) {
            return base64 as! T
        }
        
        // 5️⃣ Decodable Models
        if let decoded = try decodeDecodable(data: data, as: T.self) {
            return decoded
        }
        
        throw NetworkError.decodingFailed
    }
    
    func decodeDecodable<T>(
        data: Data,
        as type: T.Type
    ) throws -> T? {
        
        guard let decodableType = T.self as? Decodable.Type else {
            return nil
        }
        
        let decoded = try JSONDecoder().decode(decodableType, from: data)
        return decoded as? T
    }
}
