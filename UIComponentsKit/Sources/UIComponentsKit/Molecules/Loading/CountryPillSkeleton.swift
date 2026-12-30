//
//  CountryPillSkeleton.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct CountryPillSkeleton: View {
    private let placeholderCount = 4

    var body: some View {
        HStack(spacing: Tokens.Layout.size(.eight)) {
            ForEach(0..<placeholderCount, id: \.self) { _ in
                Capsule()
                    .fill(Color.secondary.opacity(0.16))
                    .frame(width: 104, height: 48)
            }
        }
        .redacted(reason: .placeholder)
        .shimmering()
        .clipped()
        .accessibilityHidden(true)
    }
}
