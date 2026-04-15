//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 18/01/2026.
//

import Foundation

public enum RegisterSegmentTypes: String, CaseIterable, SegmentItemProtocol {
    public var id: Self { self }

    case signIn = "Sign in"
    case signUp = "Sign up"
    
    public var title: String {
        self.rawValue
    }
}
