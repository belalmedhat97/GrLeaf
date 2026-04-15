//
//  BasicInputFieldStyles.swift
//  UIComponentsKit
//
//  Created by belal medhat on 06/01/2026.
//

import SwiftUI
public enum BasicInputFieldStyles {
    case primary
    case secondary
    
    var forground: Color {
        switch self {
        case .primary, .secondary:
            return Tokens.Colors.Texts.inputFields.primary
        }
    }
    
    var font: Font {
        switch self {
        case .primary:
            return .setCustom(.InterBold,
                size: Tokens.Layout.Components.basicTextFieldHeaderFontSize)
        case .secondary:
            return .setCustom(.InterRegular,
                              size: Tokens.Layout.Components.basicTextFieldInputFontSize)
        }
    }
}
