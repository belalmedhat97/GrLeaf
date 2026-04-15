//
//  AppPreferences.swift
//  GrLeaf
//
//  Created by belal medhat on 09/04/2026.
//

import Foundation
// MARK: - Keys

enum PreferencesKey: String {
    case isOnboarded
}

// MARK: - Protocol (for testability)

protocol AppPreferences {
    var isOnboarded: Bool { get set }
    
    func clear()
}

// MARK: - Implementation
@Observable
final class UserDefaultsPreferences: AppPreferences {
    
    private let defaults: UserDefaults
    
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }
    
    var isOnboarded: Bool {
        get { defaults.bool(forKey: PreferencesKey.isOnboarded.rawValue) }
        set { defaults.set(newValue, forKey: PreferencesKey.isOnboarded.rawValue) }
    }
    
    func clear() {
        defaults.removeObject(forKey: PreferencesKey.isOnboarded.rawValue)
    }
}
