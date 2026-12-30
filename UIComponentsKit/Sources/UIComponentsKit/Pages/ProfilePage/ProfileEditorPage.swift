//
//  ProfileEditorPage.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public enum ProfileEditorKind: Hashable {
    case displayName
    case email
    case password

    var title: String {
        switch self {
        case .displayName: "Edit Display Name"
        case .email: "Edit Email"
        case .password: "Change Password"
        }
    }
}

public struct ProfileEditorPage: View {
    private let kind: ProfileEditorKind
    private let initialValue: String
    private let isSaving: Bool
    private let onSave: (String) -> Void
    @State private var value = ""
    @State private var confirmation = ""

    public init(kind: ProfileEditorKind, initialValue: String = "", isSaving: Bool = false, onSave: @escaping (String) -> Void) {
        self.kind = kind
        self.initialValue = initialValue
        self.isSaving = isSaving
        self.onSave = onSave
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 8) {
                Text(kind.title).font(.largeTitle.bold())
                Text(description).font(.subheadline).foregroundStyle(.secondary)
            }
            VStack(alignment: .leading, spacing: 8) {
                Text(fieldTitle).font(.subheadline.weight(.semibold))
                input.textFieldStyle(.roundedBorder).textInputAutocapitalization(.never).autocorrectionDisabled()
                if kind == .password {
                    Text("Use at least 8 characters.").font(.caption).foregroundStyle(.secondary)
                    Text("Confirm New Password").font(.subheadline.weight(.semibold)).padding(.top, 8)
                    SecureField("Confirm your new password", text: $confirmation).textFieldStyle(.roundedBorder)
                }
            }
            Spacer()
            BasicButton(.init(title: buttonTitle, style: .primary, height: 52)) { onSave(value) }
                .disabled(!isValid || isSaving)
                .opacity(isValid && !isSaving ? 1 : 0.5)
        }
        .padding(20)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { if value.isEmpty { value = initialValue } }
    }

    @ViewBuilder private var input: some View {
        switch kind {
        case .displayName: TextField("Display Name", text: $value)
        case .email: TextField("Email Address", text: $value).keyboardType(.emailAddress)
        case .password: SecureField("Enter a new password", text: $value)
        }
    }

    private var description: String {
        switch kind {
        case .displayName: "Choose the name shown on your profile."
        case .email: "Update your email address. Verification may be required after changing it."
        case .password: "Set a new password to keep your account secure."
        }
    }

    private var fieldTitle: String {
        switch kind {
        case .displayName: "Display Name"
        case .email: "Email Address"
        case .password: "New Password"
        }
    }

    private var buttonTitle: String { isSaving ? "Saving…" : kind == .password ? "Update Password" : "Save Changes" }

    private var isValid: Bool {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        switch kind {
        case .displayName: return trimmed.count >= 2 && trimmed != initialValue
        case .email: return trimmed.contains("@") && trimmed.contains(".") && trimmed != initialValue
        case .password: return value.count >= 8 && value == confirmation
        }
    }
}
