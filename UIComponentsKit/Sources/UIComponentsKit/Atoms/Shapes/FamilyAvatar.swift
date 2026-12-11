//
//  FamilyAvatar.swift
//  UIComponentsKit
//
//  Created by belal medhat on 03/08/2026.
//

import SwiftUI
struct FamilyAvatar: View {

    let title: String
    let slug: String

    var body: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: slug.familyGradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 58, height: 58)
            .shadow(color: .gray, radius: 0.8)
            .overlay {
                Text(String(title.prefix(2)).uppercased())
                    .font(.title3.weight(.bold))
                    .foregroundStyle(.white)
            }
    }
}
