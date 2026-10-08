//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/03/2026.
//

import SwiftUI

// Model for toast feedback molecules.
@Observable
public class BasicToastModel: Identifiable {
    public let id = UUID()
    @ObservationIgnored
    var text: String
    @ObservationIgnored
    var type: ToastType
    public var isShowing: Bool = false

    public init(text: String = "", type: ToastType = .success) {
        self.text = text
        self.type = type
    }
    
    public func set(text: String, type: ToastType) {
        self.text = text
        self.type = type
    }
}

