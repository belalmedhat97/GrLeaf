//
//  File.swift
//  NetworkKit
//
//  Created by belal medhat on 19/03/2026.
//

import Foundation
public enum EmailVerificationRoute: Service {
    case status(String)
    case verify(String)
    public var baseURL: String {
        switch self {
        case .status, .verify:
            Endpoints.baseURL
        }
    }
    
    public var path: String {
        switch self {
        case .status:
            Endpoints.functions + Endpoints.verificationStatus
        case .verify:
            Endpoints.verificationRequest
        }
    }
    
    public var method: HTTPMethod {
        switch self {
        case .status, .verify:
                .post
        }
    }
    
    public var headers: [String : String] {
        switch self {
        case .status, .verify:
            [HeaderKeys.applicationId.rawValue: HeaderValues.Secrets.appId.rawValue,
             HeaderKeys.apiKey.rawValue: HeaderValues.Secrets.apiKey.rawValue,
             HeaderKeys.contentType.rawValue: HeaderValues.contentType.rawValue]
        }
    }
    
    public var parameters: RequestParams {
        switch self {
        case .status(let email):
            return .body(["email": email])
        case .verify(let email):
            return .body(["email": email])
        }
    }
}
