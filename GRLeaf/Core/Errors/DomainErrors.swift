//
//  DomainErrors.swift
//  GrLeaf
//
//  Created by belal medhat on 22/03/2026.
//

import Foundation
import NetworkKit

public struct APIError: Decodable, Error, Sendable {
    public let error: String
    public let code: Int
    
    public init(error: String, code: Int) {
        self.error = error
        self.code = code
    }
}

enum ParseErrorCode: Int {
    case unknown = -1

    // MARK: - General
    case internalServerError = 1
    case serviceUnavailable = 2
    case clientDisconnected = 4
    case requestTimeout = 124

    // MARK: - Network
    case connectionFailed = 100

    // MARK: - Object / Database
    case objectNotFound = 101
    case invalidQuery = 102
    case invalidClassName = 103
    case missingObjectId = 104
    case invalidKeyName = 105
    case invalidPointer = 106
    case invalidJSON = 107
    case commandUnavailable = 108
    case notInitialized = 109
    case incorrectType = 111
    case invalidChannelName = 112
    case pushMisconfigured = 115
    case objectTooLarge = 116
    case operationForbidden = 119
    case cacheMiss = 120

    // MARK: - File
    case invalidFileName = 122
    case invalidACL = 123

    // MARK: - Validation
    case validationError = 142
    case invalidEmail = 125
    case duplicateValue = 137

    // MARK: - Rate Limit
    case requestLimitExceeded = 155

    // MARK: - Cloud Code
    case cloudCodeError = 141

    // MARK: - Auth / User
    case usernameMissing = 200
    case passwordMissing = 201
    case usernameTaken = 202
    case emailTaken = 203
    case emailMissing = 204
    case userNotFound = 205
    case sessionMissing = 206
    case mustCreateUserThroughSignup = 207
    case accountAlreadyLinked = 208
    case invalidSessionToken = 209

    // MARK: - Linking
    case linkedIdMissing = 250
    case invalidLinkedSession = 251
}


enum AppError: Error {
    case auth(message: String)
    case validation(message: String)
    case network(message: String)
    case system(message: String)
}

enum AuthError {
    case userNotFound
    case invalidSession
    case sessionMissing
    case accountAlreadyLinked
    case unauthorized
}

enum ValidationError {
    case invalidEmail
    case missingUsername
    case missingPassword
    case duplicateValue
    case generic
}

enum NetworkFailure {
    case connectionFailed
    case timeout
    case serverUnavailable
    case invalidResponse
}

enum ServerError {
    case internalError
    case invalidRequest
    case decodingFailed
    case forbidden
    case unknown
}

//enum AppError: Error {
//    case auth(AuthError)
//    case validation(ValidationError)
//    case network(NetworkFailure)
//    case server(ServerError)
//
//    case unknown(Error)
//}

extension AppError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .auth(let type),
             .validation(let type),
             .network(let type),
             .system(let type):
            return type
        }
    }
}

struct APIErrorMapper {

    static func map(_ error: APIError) -> AppError {
        let code = ParseErrorCode(rawValue: error.code)
        let message = error.error
        switch code {
        // MARK: - AUTH
        case .objectNotFound,
             .userNotFound,
             .invalidSessionToken,
             .accountAlreadyLinked,
             .sessionMissing,
             .mustCreateUserThroughSignup,
             .invalidLinkedSession,
             .linkedIdMissing:
            return .auth(message: message)
        // MARK: - VALIDATION
        case .invalidEmail,
             .usernameMissing,
             .passwordMissing,
             .usernameTaken,
             .emailTaken,
             .emailMissing,
             .duplicateValue,
             .validationError:
            return .validation(message: message)
        // MARK: - NETWORK
        case .connectionFailed,
             .requestTimeout,
             .internalServerError,
             .serviceUnavailable,
             .clientDisconnected:
            return .network(message: message)
        // MARK: - DATABASE / REQUEST
        case .invalidQuery,
             .invalidClassName,
             .missingObjectId,
             .invalidKeyName,
             .invalidPointer,
             .invalidJSON,
             .incorrectType,
             .operationForbidden,
             .cacheMiss,
             .invalidChannelName,
             .notInitialized,
             .commandUnavailable,
             .pushMisconfigured:
            return .system(message: message)
        // MARK: - RATE LIMIT
        case .requestLimitExceeded:
            return .system(message: message)
        // MARK: - CLOUD
        case .cloudCodeError:
            return .system(message: message)
        // MARK: - FILE
        case .invalidFileName,
             .invalidACL,
             .objectTooLarge:
            return .system(message: message)
        // MARK: - DEFAULT
        case .none, .unknown:
            return .system(message: message)
        }
    }
}
struct NetworkErrorMapper {
    static func map(_ error: NetworkError) -> AppError {
        switch error {
        case .unauthorized:
            return .auth(message: "Unauthorized")

        case .serverError:
            return .network(message: "Server unavailable")

        case .invalidResponse:
            return .network(message: "Invalid response")

        case .decodingFailed:
            return .system(message: "Decoding failed")

        case .clientError:
            return .system(message: "Client error")

        case .unknown:
            return .system(message: "Unknown error")
        case .invalidURL:
            return .network(message: "Invalid url")

        case .transport(_):
            return .network(message: "Invalid response")

        case .encodingFailed(_):
            return .network(message: "Invalid response")

        case .forbidden:
            return .network(message: "Invalid response")

        case .cancelled:
            return .network(message: "Invalid response")

        case .emptyResponse:
            return .network(message: "Invalid response")

        }
    }
}

struct ErrorMapper {
    static func map(_ error: Error) -> AppError {
        mapWithCategory(error).error
    }

    static func mapWithCategory(_ error: Error) -> (error: AppError, category: ParseErrorCode?) {
        if let appError = error as? AppError {
            return (appError, nil)
        }

        if let apiError = error as? APIError {
            let code = ParseErrorCode(rawValue: apiError.code)
            return (APIErrorMapper.map(apiError), code)
        }

        if let networkError = error as? NetworkError {
            return (NetworkErrorMapper.map(networkError), nil)
        }

        if let urlError = error as? URLError {
            return (.network(message: urlError.localizedDescription), nil)
        }

        return (.system(message: error.localizedDescription), nil)
    }
}
