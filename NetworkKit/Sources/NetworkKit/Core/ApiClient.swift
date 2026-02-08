//
//  ApiClient.swift
//  NetworkKit
//
//  Created by belal medhat on 20/01/2026.
//

import Foundation
public protocol NetworkClient {
    func request<T: Decodable>(_ service: Service) async throws -> T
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

    public func request<T: Decodable>(_ service: Service) async throws -> T {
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
                    return try JSONDecoder().decode(T.self, from: data)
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
