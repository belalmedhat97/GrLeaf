//
//  Spacings.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI
extension Tokens {
    
    public enum Layout {
        
        // Single source of truth for all spacing values
        public enum Value: CGFloat, CaseIterable {
            case two = 2, four = 4, eight = 8, twelve = 12, sixteen = 16
            case twenty = 20, twentyFour = 24, thirtyTwo = 32, fortyEight = 48
            case sixtyFour = 64, eighty = 80, hundred = 100
        }
        public enum Components {
            // MARK: - onboarding
            // App avatar
            public static let appAvatarSize = Value.eighty.rawValue
            public static let appAvatarCornerRadius = Value.twentyFour.rawValue
            
            
            // Buttons
            public static let normalButtonHeight = Value.sixtyFour.rawValue - Value.four.rawValue
            public static let normalButtonFontSize = Value.sixteen.rawValue
            public static let buttonCornerRadius = Value.sixteen.rawValue
            
            
            // Avatars
            public static let avatarThumb = Value.thirtyTwo.rawValue
            public static let avatarProfile = Value.sixtyFour.rawValue
            
            // Inputs
            
            public static let basicTextFieldHeaderFontSize = Value.twelve.rawValue
            public static let basicTextFieldInputFontSize = Value.twelve.rawValue + Value.two.rawValue
            
            // Segment
    
            public static let basicSegmentItemFontSize = Value.twelve.rawValue + Value.two.rawValue

        }
        // MARK: - Size, Margin, Padding
        public static func size(_ value: Value) -> CGFloat {
            return value.rawValue
        }
        
        public static func margin(_ value: Value) -> CGFloat {
            return size(value)
        }
        
        public static func padding(_ value: Value) -> CGFloat {
            return size(value)
        }
        
        public static func radius(_ value: Value) -> CGFloat {
            return value.rawValue
        }
        
        // MARK: - Padding Edges
        public enum PaddingEdge {
            case rightLeft(Value), topBottom(Value), left(Value), right(Value), top(Value), bottom(Value)
            
            public var edgeInsets: EdgeInsets {
                switch self {
                case .rightLeft(let v): return EdgeInsets(top: 0, leading: v.rawValue, bottom: 0, trailing: v.rawValue)
                case .topBottom(let v): return EdgeInsets(top: v.rawValue, leading: 0, bottom: v.rawValue, trailing: 0)
                case .left(let v): return EdgeInsets(top: 0, leading: v.rawValue, bottom: 0, trailing: 0)
                case .right(let v): return EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: v.rawValue)
                case .top(let v): return EdgeInsets(top: v.rawValue, leading: 0, bottom: 0, trailing: 0)
                case .bottom(let v): return EdgeInsets(top: 0, leading: 0, bottom: v.rawValue, trailing: 0)
                }
            }
        }
    }
}
