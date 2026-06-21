//
//  Typographies.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI
extension Tokens {
    
    public enum Typographies {
        case InterBlack
        case InterBlackItalic
        case InterBold
        case InterBoldItalic
        case InterExtraBold
        case InterExtraBoldItalic
        case InterItalic
        case InterBlackLight
        case InterLightItalic
        case InterMedium
        case InterMediumItalic
        case InterRegular
        case InterSemiBold
        case InterSemiBoldItalic
        
        public static func use(_ type: Self) -> String {
            switch type {
            case .InterBlack: "Inter-Black"
            case .InterBlackItalic: "Inter-BlackItalic"
            case .InterBold: "Inter-Bold"
            case .InterBoldItalic: "Inter-BoldItalic"
            case .InterExtraBold: "Inter-ExtraBold"
            case .InterExtraBoldItalic: "Inter-ExtraBoldItalic"
            case .InterItalic: "Inter-Italic"
            case .InterBlackLight: "Inter-BlackLight"
            case .InterLightItalic: "Inter-LightItalic"
            case .InterMedium: "Inter-Medium"
            case .InterMediumItalic: "Inter-MediumItalic"
            case .InterRegular: "Inter-Regular"
            case .InterSemiBold: "Inter-SemiBold"
            case .InterSemiBoldItalic: "Inter-SemiBoldItalic"
            }
        }
        
        
    }
}
    public extension Font {
        static func setCustom(_ style: Tokens.Typographies, size: CGFloat) -> Font {
            .custom(Tokens.Typographies.use(style), size: size)
        }
}
