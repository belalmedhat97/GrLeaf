//
//  ProfileSummaryCard.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public struct ProfileSummaryCard: View {
    private let displayName: String
    private let email: String
    private let isEmailVerified: Bool

    public init(displayName: String, email: String, isEmailVerified: Bool) {
        self.displayName = displayName
        self.email = email
        self.isEmailVerified = isEmailVerified
    }

    public var body: some View {
        HStack(spacing: 16) {
            Text(initials)
                .font(.title2.weight(.bold))
                .foregroundStyle(Tokens.Colors.Backgrounds.darkGreen)
                .frame(width: 64, height: 64)
                .background(Tokens.Colors.Backgrounds.lightGreen, in: Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(displayName).font(.headline)
                Text(email).font(.subheadline).foregroundStyle(.secondary)
                Label(isEmailVerified ? "Verified" : "Not Verified",
                      systemImage: isEmailVerified ? "checkmark.circle.fill" : "exclamationmark.circle.fill")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(isEmailVerified ? Tokens.Colors.Backgrounds.darkGreen : .orange)
            }
            Spacer()
        }
        .padding(16)
        .background(.background, in: RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
    }

    private var initials: String {
        let characters = displayName.split(separator: " ").prefix(2).compactMap(\.first)
        let value = String(characters)
        return value.isEmpty ? "?" : value.uppercased()
    }
}
