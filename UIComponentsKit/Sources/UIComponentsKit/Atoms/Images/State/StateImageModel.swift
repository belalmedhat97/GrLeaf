//
//  StateImageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/08/2026.
//

import SwiftUI
public struct StateImageModel : Sendable {
    let systemName: String
    let size: CGFloat
    let background: Color
    let foreground: Color
    var cornerRadius: CGFloat
    public init(systemName: String,
                size: CGFloat,
                background: Color,
                foreground: Color,
                cornerRadius: CGFloat = 100) {
        self.systemName = systemName
        self.size = size
        self.background = background
        self.foreground = foreground
        self.cornerRadius = cornerRadius
    }
}
extension StateImageModel {
    public static let empty = StateImageModel(systemName: "leaf",
                                   size: 80,
                                   background: Tokens.Colors.Backgrounds.lightGreen,
                                   foreground: Tokens.Colors.Texts.subtitle)
    
    public static let network = StateImageModel(systemName: "icloud.slash",
                                   size: 80,
                                   background: .pink.opacity(0.2),
                                   foreground: .red)
    
    public static let server = StateImageModel(systemName: "exclamationmark.triangle",
                                   size: 80,
                                               background: .orange.opacity(0.8),
                                   foreground: .black)
}
