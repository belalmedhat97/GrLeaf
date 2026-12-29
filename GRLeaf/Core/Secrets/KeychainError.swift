//
//  KeychainError.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import Security

enum KeychainError: LocalizedError {
    case itemNotFound
    case invalidData
    case unhandled(OSStatus)

    var errorDescription: String? {
        switch self {
        case .itemNotFound:
            "The requested Keychain item was not found."
        case .invalidData:
            "The Keychain item contains invalid data."
        case .unhandled(let status):
            SecCopyErrorMessageString(status, nil) as String?
                ?? "Keychain operation failed with status \(status)."
        }
    }
}
