//
//  ProfilePage.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct ProfilePage: View {
    private let model: ProfilePageModel
    private let onAction: (ProfilePageAction) -> Void
    private let onRetry: () -> Void

    init(_ model: ProfilePageModel, onAction: @escaping (ProfilePageAction) -> Void, onRetry: @escaping () -> Void) {
        self.model = model
        self.onAction = onAction
        self.onRetry = onRetry
    }

    var body: some View {
        Group {
            switch model.state {
            case .idle, .loading:
                ProfilePageSkeleton()
            case .loaded(let content):
                ProfilePageContentView(content: content, onAction: onAction)
            case .empty(let state), .failed(let state):
                VStack(spacing: 16) {
                    ViewStateCard(state)
                    BasicButton(.init(title: "Try Again", style: .primary, height: 50), onRetry)
                        .padding(.horizontal, 24)
                }
            }
        }
        .navigationTitle("Profile")
        .background(Color(uiColor: .systemGroupedBackground))
    }
}

private struct ProfilePageContentView: View {
    let content: ProfilePageContent
    let onAction: (ProfilePageAction) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                ProfileSummaryCard(displayName: content.displayName, email: content.email, isEmailVerified: content.isEmailVerified)
                ProfileSection(title: "ACCOUNT", rows: [
                    .init(id: ProfilePageAction.displayName.rawValue, title: "Display Name", systemImage: "person", value: content.displayName),
                    .init(id: ProfilePageAction.email.rawValue, title: "Email", systemImage: "envelope", value: content.email),
                    .init(id: ProfilePageAction.password.rawValue, title: "Password", subtitle: "Change your account password", systemImage: "lock")
                ], onAction: onAction)
                ProfileSection(title: "ACCOUNT ACTIONS", rows: [
                    .init(id: ProfilePageAction.deleteAccount.rawValue, title: "Delete Account", subtitle: "Permanently delete your account and data", systemImage: "trash", isDestructive: true),
                    .init(id: ProfilePageAction.logOut.rawValue, title: "Log Out", subtitle: "Sign out from this device", systemImage: "rectangle.portrait.and.arrow.right", isDestructive: true)
                ], onAction: onAction)
            }
            .padding(16)
        }
    }
}

private struct ProfileSection: View {
    let title: String
    let rows: [ProfileActionRowModel]
    let onAction: (ProfilePageAction) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.caption).foregroundStyle(.secondary).padding(.leading, 8)
            VStack(spacing: 0) {
                ForEach(rows) { row in
                    ProfileActionRow(row) {
                        guard let action = ProfilePageAction(rawValue: row.id) else { return }
                        onAction(action)
                    }
                    if row.id != rows.last?.id {
                        Divider().padding(.leading, 58)
                    }
                }
            }
            .padding(.horizontal, 12)
            .background(.background, in: RoundedRectangle(cornerRadius: 16))
        }
    }
}

private struct ProfilePageSkeleton: View {
    var body: some View {
        VStack(spacing: 20) {
            RoundedRectangle(cornerRadius: 16).fill(.quaternary).frame(height: 96)
            ForEach(0..<2, id: \.self) { _ in
                RoundedRectangle(cornerRadius: 16).fill(.quaternary).frame(height: 170)
            }
            Spacer()
        }
        .padding(16)
        .redacted(reason: .placeholder)
    }
}
