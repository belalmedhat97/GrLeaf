//
//  CircularActionLabel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public struct CircularActionLabel: View {
    private let systemName: String
    private let tint: Color

    public init(systemName: String, tint: Color = .secondary) {
        self.systemName = systemName
        self.tint = tint
    }

    public var body: some View {
        Image(systemName: systemName)
            .font(.title3.weight(.medium))
            .foregroundStyle(tint)
    }
}
