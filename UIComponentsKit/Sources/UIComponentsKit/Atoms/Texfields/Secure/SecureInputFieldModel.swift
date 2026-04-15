//
//  SecureInputFieldModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import SwiftUI
public final class SecureInputFieldModel {
    public let placeholder: String
    public let secureText: Binding<String>
    public let style: BasicInputFieldStyles
    
    public init(
        placeholder: String,
        secureText: Binding<String>,
        style: BasicInputFieldStyles,
    ) {
        self.placeholder = placeholder
        self.secureText = secureText
        self.style = style
    }
}
