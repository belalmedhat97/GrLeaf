//
//  Typographies.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import CoreText
import Foundation
import SwiftUI

extension Tokens {
    public enum Typographies: CaseIterable, Sendable {
        case InterBlack
        case InterBlackItalic
        case InterBold
        case InterBoldItalic
        case InterExtraBold
        case InterExtraBoldItalic
        case InterItalic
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
            case .InterMedium: "Inter-Medium"
            case .InterMediumItalic: "Inter-MediumItalic"
            case .InterRegular: "Inter-Regular"
            case .InterSemiBold: "Inter-SemiBold"
            case .InterSemiBoldItalic: "Inter-SemiBoldItalic"
            }
        }

        private static let registerFontsOnce: Void = {
            for typography in allCases {
                let name = use(typography)
                guard let url = Bundle.module.url(forResource: name, withExtension: "otf")
                    ?? Bundle.module.url(forResource: name, withExtension: "otf", subdirectory: "Fonts") else {
                    continue
                }
                var error: Unmanaged<CFError>?
                CTFontManagerRegisterFontsForURL(url as CFURL, .process, &error)
            }
        }()

        /// Registers all bundled Inter fonts from `UIComponentsKit` once for the current process.
        public static func registerFonts() {
            _ = registerFontsOnce
        }
    }
}

public extension Font {
    static func setCustom(_ style: Tokens.Typographies, size: CGFloat) -> Font {
        Tokens.Typographies.registerFonts()
        return .custom(Tokens.Typographies.use(style), size: size)
    }
}
