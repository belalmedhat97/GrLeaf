//
//  ChatColors.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI
import UIKit

public enum ChatColors {
    public static let accent = adaptive(
        light: Tokens.Colors.Texts.primary,
        dark: Tokens.Colors.Backgrounds.lightGreen
    )
    public static let secondaryText = adaptive(
        light: Tokens.Colors.Texts.secondary,
        dark: Tokens.Colors.Borders.lightGray
    )
    public static let outline = Tokens.Colors.Texts.secondary.opacity(0.85)

    private static func adaptive(light: Color, dark: Color) -> Color {
        let lightColor = UIColor(light)
        let darkColor = UIColor(dark)
        return Color(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark ? darkColor : lightColor
        })
    }
}
