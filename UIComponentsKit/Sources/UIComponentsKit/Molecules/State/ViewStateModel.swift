//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/08/2026.
//

import Foundation

// Model for state-message molecules.
public struct ViewStateModel {
    let title: String
    let body: String
    let icon: StateImageModel
    let action: (() -> Void)?
    public init(title: String,
         body: String,
         icon: StateImageModel,
        action: (() -> Void)? = nil) {
        self.title = title
        self.body = body
        self.icon = icon
        self.action = action
    }
    

    

}

extension ViewStateModel {
    public static var empty: Self {
        return .init(title: "No Plants Found",
                         body: "We couldn't find any plants matching your search. Try adjusting your filters or explore our full collection.",
                     icon: .empty)
    }
    
    public static var network: Self {
        return .init(title: "You're Offline",
                         body: "Check your internet connection and try again.",
                     icon: .server)
    }
    
}
