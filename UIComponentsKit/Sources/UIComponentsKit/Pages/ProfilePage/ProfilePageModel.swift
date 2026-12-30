//
//  ProfilePageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation

public struct ProfilePageContent {
    public let displayName: String
    public let email: String
    public let isEmailVerified: Bool

    public init(displayName: String, email: String, isEmailVerified: Bool) {
        self.displayName = displayName
        self.email = email
        self.isEmailVerified = isEmailVerified
    }
}

public struct ProfilePageModel {
    public var state: ViewState<ProfilePageContent>

    public init(state: ViewState<ProfilePageContent> = .idle) {
        self.state = state
    }
}

public enum ProfilePageAction: String {
    case displayName
    case email
    case password
    case deleteAccount
    case logOut
}
