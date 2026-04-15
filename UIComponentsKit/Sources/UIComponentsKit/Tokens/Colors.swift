//
//  Colors.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI
extension Tokens {
    public enum Colors {

        public enum Texts {
            public static let primary = Color(.greenFontDark)
            public static let secondary = Color(.grayFontDark)
            public static let subtitle = Color(.greenSubtitleDark)
            
            public enum inputFields {
                public static let primary = Color(.greenFontDarkField)
            }
        }
        
        public enum Backgrounds {
            public static let lightGreen = Color(.greenLight)
            public static let lightPink = Color(.pinkLight)
            public static let darkGreen = Color(.greenDark)
            public static let extraLightGreen = Color(.greenExtraLight)
            public static let darkGray = Color(.grayDarkToast)
        }
        
        public enum Borders {
            public static let lightGray = Color(.grayLight)
        }
    }
}

