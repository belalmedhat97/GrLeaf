//
//  SegmentItemStyle.swift
//  UIComponentsKit
//
//  Created by belal medhat on 13/01/2026.
//

import SwiftUI
enum SegmentItemStyle {
    case inactive
    case active
    
    var foreground: Color {
        switch self {
        case .inactive:
            return  Tokens.Colors.Texts.secondary
        case .active:
            return Tokens.Colors.Texts.inputFields.primary
        }
    }
    
    var background: Color {
        switch self {
        case .inactive:
            return Color.clear
        case .active:
            return Color.white
        }
    }
    
    var font: Font {
        switch self {
        case .inactive:
            return .setCustom(.InterRegular,
                              size: Tokens.Layout.Components.basicSegmentItemFontSize)
        case .active:
            return .setCustom(.InterBold,
                               size: Tokens.Layout.Components.basicSegmentItemFontSize)
        }
    }
}
enum SegmentItemStatus {
    case inactive
    case active
}
