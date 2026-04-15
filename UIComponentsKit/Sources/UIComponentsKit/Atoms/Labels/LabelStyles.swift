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
    case body        // Standard paragraph text
    case caption     // Small auxiliary text
    
    var forground: Color {
        switch self {
        case .primary, .body:
            return Tokens.Colors.Texts.primary
        case .secondary, .caption:
            return Tokens.Colors.Texts.secondary
        }
    }
    
    var font: Font {
        switch self {
        case .primary:
            return .setCustom(.InterBold,
                              size: Tokens.Layout.size(.thirtyTwo))
        case .secondary, .body:
            return .setCustom(.InterRegular,
                              size: Tokens.Layout.size(.sixteen))
        case .caption:
            return .setCustom(.InterRegular,
                              size: Tokens.Layout.size(.twelve))
        }
    }
    
}
