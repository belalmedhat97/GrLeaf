//
//  File.swift
//  NetworkKit
//
//  Created by belal medhat on 03/03/2026.
//

import Foundation
public enum ForgotPasswordRoute: Service {
    case reset(String)
    public var baseURL: String {
        switch self {
        case .reset:
            Endpoints.baseURL
        }
    }
    
    public var path: String {
        switch self {
        case .reset:
            Endpoints.resetPassword
        }
    }
    
    public var method: HTTPMethod {
        switch self {
        case .reset:
                .post
        }
    }
    
    public var headers: [String : String] {
        switch self {
        case .reset:
            [HeaderKeys.applicationId.rawValue: HeaderValues.Secrets.appId.rawValue,
             HeaderKeys.apiKey.rawValue: HeaderValues.Secrets.apiKey.rawValue,
             HeaderKeys.contentType.rawValue: HeaderValues.contentType.rawValue]
        }
    }
    
    public var parameters: RequestParams {
        switch self {
        case .reset(let email):
            return .body(["email": email])
        }
    }
}
