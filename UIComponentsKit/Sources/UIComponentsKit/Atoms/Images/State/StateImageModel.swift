//
//  StateImageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/08/2026.
//

import SwiftUI
public struct StateImageModel {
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
