//
//  ApiClient.swift
//  NetworkKit
//
//  Created by belal medhat on 20/01/2026.
//

import Foundation

public struct APIError: Decodable, Error, Sendable {
    public let error: String
    public let code: Int

    public init(error: String, code: Int) {
        self.error = error
        self.code = code
    }
}
public struct EmptyDTO: Decodable {}

public enum APIResponse<T: Decodable>: Decodable {
    case success(T)
    case failure(APIError)
    
    enum CodingKeys: String, CodingKey {
        case code, error
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        if let code = try? container.decode(Int.self, forKey: .code),
           let message = try? container.decode(String.self, forKey: .error) {
            self = .failure(APIError(error: message, code: code))
        } else {
            let value = try T(from: decoder)
            self = .success(value)
        }
    }
}

public protocol NetworkClient {
    func request<T: Decodable>(_ service: Service) async throws -> APIResponse<T>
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
    
    public func request<T: Decodable>(_ service: Service) async throws -> APIResponse<T> {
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
                    return try decode(data: data, response: http)
                case 500..<600:
                    throw NetworkError.serverError(http.statusCode)
                default:
                    throw NetworkError.unknown
                }
            } catch is CancellationError {
                throw CancellationError()
            } catch let error as URLError where error.code == .cancelled {
                throw CancellationError()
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
    
    func decode<T: Decodable>(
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
    
    // ✅ Generic Decodable function (works with APIResponse<T>)
    func decodeDecodable<T: Decodable>(
        data: Data,
        as type: T.Type
    ) throws -> T? {
        try JSONDecoder().decode(T.self, from: data)
    }
}
