//
//  File.swift
//  NetworkKit
//
//  Created by belal medhat on 27/01/2026.
//

import Foundation
import Security

public protocol TokenManager {
    func save(token: String) throws
    func loadToken() -> String?
    func clearToken() throws
}
public final class TokenManagerImpl: TokenManager {
    private let account = "access_token"

    public init() { }

    public func save(token: String) throws {
        let data = Data(token.utf8)

        try? clearToken()

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: account,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlocked
        ]

        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw NetworkError.unknown
        }
    }

    public func loadToken() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard
            status == errSecSuccess,
            let data = result as? Data
        else { return nil }

        return String(decoding: data, as: UTF8.self)
    }

    public func clearToken() throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: account
        ]

        SecItemDelete(query as CFDictionary)
    }
}
