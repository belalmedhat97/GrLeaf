//
//  RegisterRoute.swift
//  NetworkKit
//
//  Created by belal medhat on 21/01/2026.
//

import Foundation
public enum RegisterRoute: Service {
    case signUp([String: Any])
    case signIn([String: Any])
    
    public var baseURL: String {
        switch self {
        case .signUp, .signIn:
            Endpoints.baseURL
        }
    }
    
    public var path: String {
        switch self {
        case .signUp:
            Endpoints.signUp
        case .signIn:
            Endpoints.signIn
        }
    }
    
    public var method: HTTPMethod {
        switch self {
        case .signUp, .signIn:
                .post
        }
    }
    
    public var headers: [String : String] {
        switch self {
        case .signUp, .signIn:
            [HeaderKeys.applicationId.rawValue: HeaderValues.Secrets.appId.rawValue,
             HeaderKeys.apiKey.rawValue: HeaderValues.Secrets.apiKey.rawValue,
             HeaderKeys.contentType.rawValue: HeaderValues.contentType.rawValue]
        }
    }
    
    public var parameters: RequestParams {
        switch self {
        case .signUp(let registerInfo):
                .body(registerInfo)
        case .signIn(let loginInfo):
                .body(loginInfo)
        }
    }
    

    
    
}
