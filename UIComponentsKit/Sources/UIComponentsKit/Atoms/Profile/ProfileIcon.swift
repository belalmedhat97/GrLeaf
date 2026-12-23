//
//  ProfileIcon.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public struct ProfileIcon: View {
    private let systemName: String
    private let color: Color

    public init(systemName: String, color: Color = Tokens.Colors.Backgrounds.darkGreen) {
        self.systemName = systemName
        self.color = color
    }

    public var body: some View {
        Image(systemName: systemName)
            .font(.title3.weight(.medium))
            .foregroundStyle(color)
            .frame(width: 44, height: 44)
            .background(color.opacity(0.1), in: Circle())
    }
}
