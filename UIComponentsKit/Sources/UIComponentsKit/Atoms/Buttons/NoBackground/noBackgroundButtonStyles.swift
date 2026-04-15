//
//  noBackgroundButtonStyles.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/01/2026.
//

import SwiftUI
public enum noBackgroundButtonStyles {
    case primary


    var foreground: Color {
        switch self {
        case .primary:
            return Tokens.Colors.Texts.subtitle
        }
    }

    var font: Font {
        .setCustom(.InterBold,
            size: Tokens.Layout.Components.normalButtonFontSize
        )
    }
}
