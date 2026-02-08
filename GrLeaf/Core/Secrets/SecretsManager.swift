//
//  SecretsManager.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

import Foundation
protocol SecretsManager {
    func save(_ secret: String) throws
    func load() throws -> String
    func clear() throws
}
final class SecretsManagerImpl: SecretsManager {
    private let key: SecretKeys

    public init(key: SecretKeys) {
        self.key = key
    }

    public func save(_ secrt: String) throws {
        let data = Data(secrt.utf8)

        try? clear()

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key.rawValue,
            kSecAttrService as String: Bundle.main.bundleIdentifier!,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlocked
        ]

        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw NSError()
        }
    }

    public func load() throws -> String {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key.rawValue,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard
            status == errSecSuccess,
            let data = result as? Data
        else { throw NSError() }

        return String(decoding: data, as: UTF8.self)
    }

    public func clear() throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key.rawValue
        ]

        SecItemDelete(query as CFDictionary)
    }
}
