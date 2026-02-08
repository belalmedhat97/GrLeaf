//
//  File 2.swift
//  NetworkKit
//
//  Created by belal medhat on 27/01/2026.
//

import Foundation
public protocol AuthManager {
    var accessToken: String? { get }
    func updateToken(_ token: String) throws
    func invalidateSession() throws
}

public final class AuthManagerImpl: AuthManager {
    private let tokenManager: TokenManager
    public var accessToken: String? { tokenManager.loadToken() }
    public init(tokenManager: TokenManager) {
        self.tokenManager = tokenManager
    }
    
    public func updateToken(_ token: String) throws {
        try tokenManager.save(token: token)
    }
    
    public func invalidateSession() throws {
        try tokenManager.clearToken()
    }
}
