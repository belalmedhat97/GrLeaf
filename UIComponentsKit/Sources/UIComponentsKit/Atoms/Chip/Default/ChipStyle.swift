//
//  ChipStyle.swift
//  UIComponentsKit
//
//  Created by belal medhat on 27/08/2026.
//

import SwiftUI
public enum ChipStyle {
    case primary
    case secondary
    
    var forground: Color {
        switch self {
        case .primary:
            return Tokens.Colors.Backgrounds.darkGreen
        case .secondary:
            return .white
            
        }
    }
    
    var font: Font {
        switch self {
        case .primary:
            return .setCustom(.InterMedium,
                              size: Tokens.Layout.size(.sixteen) - 2)
        case .secondary:
            return .setCustom(.InterBold,
                              size: Tokens.Layout.size(.sixteen) - 2)
        }
    }
    
    var background: Color {
        switch self {
        case .primary:
            return Tokens.Colors.Backgrounds.extraLightGreen
        case .secondary:
            return Tokens.Colors.Backgrounds.lightGreen.opacity(0.5)
        }
    }
    
    var spacing: CGFloat {
        switch self {
        case .primary:
            return 8
        case .secondary:
            return 4
        }
    }
}
