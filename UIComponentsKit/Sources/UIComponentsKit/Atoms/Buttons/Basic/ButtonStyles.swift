//
//  NormalButtonAttributes.swift
//  UIComponentsKit
//
//  Created by belal medhat on 30/12/2025.
//

import SwiftUI
public enum ButtonStyles {
    case primary
    case secondary
    case clear

    var background: Color {
        switch self {
        case .primary:
            return Tokens.Colors.Backgrounds.darkGreen
        case .secondary:
            return Tokens.Colors.Backgrounds.lightGreen
        case .clear:
            return .clear
        }
    }

    var foreground: Color {
        switch self {
        case .primary:
            return .white
        case .secondary:
            return Tokens.Colors.Texts.primary
        case .clear:
            return Tokens.Colors.Texts.subtitle
        }
    }

    var font: Font {
        .setCustom(.InterBold,
            size: Tokens.Layout.Components.normalButtonFontSize
        )
    }
}
