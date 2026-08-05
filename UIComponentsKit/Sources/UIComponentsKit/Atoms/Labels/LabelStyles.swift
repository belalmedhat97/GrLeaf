//
//  LabelStyles.swift
//  UIComponentsKit
//
//  Created by belal medhat on 30/12/2025.
//

import SwiftUI
public enum LabelStyles {
    case primary
    case secondary
    // MARK: Body text
    case headline2
    case headline3
    case subtitle
    case body        // Standard paragraph text
    case caption     // Small auxiliary text
    case hint
    
    var forground: Color {
        switch self {
        case .primary, .body, .headline2:
            return Tokens.Colors.Texts.primary
        case .secondary, .caption:
            return Tokens.Colors.Texts.secondary
        case .headline3:
            return .white
        case .subtitle:
            return .white.opacity(0.9)
        case .hint:
            return Tokens.Colors.Backgrounds.darkGray.opacity(0.5)
        }
    }
    
    var font: Font {
        switch self {
        case .primary:
            return .setCustom(.InterBold,
                              size: Tokens.Layout.size(.thirtyTwo))
        case .headline3, .headline2:
            return .setCustom(.InterBold,
                              size: Tokens.Layout.size(.twentyFour) + 4)
        case .secondary, .body, .subtitle:
            return .setCustom(.InterRegular,
                              size: Tokens.Layout.size(.sixteen))
        case .caption:
            return .setCustom(.InterRegular,
                              size: Tokens.Layout.size(.twelve))
        case .hint:
            return .setCustom(.InterExtraBold,
                              size: Tokens.Layout.size(.twelve))
        }
    }
    
}
