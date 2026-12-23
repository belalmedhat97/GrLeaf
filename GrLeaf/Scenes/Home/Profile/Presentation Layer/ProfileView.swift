//
//  ProfileView.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import SwiftUI
import UIComponentsKit

struct ProfileView: View {
    @State private var viewModel: ProfileViewModel
    @State private var path: [ProfileEditorKind] = []
    @State private var confirmation: Confirmation?

    init(_ viewModel: ProfileViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack(path: $path) {
            Pages.Screens.profile(
                viewModel.pageModel,
                onAction: handle,
                onRetry: { Task { await viewModel.reload() } }
            )
            .toast(ToastManager.shared.toast)
            .refreshable { await viewModel.reload() }
            .task { viewModel.loadIfNeeded() }
            .navigationDestination(for: ProfileEditorKind.self) { kind in
                Pages.Screens.profileEditor(
                    kind: kind,
                    initialValue: initialValue(for: kind),
                    isSaving: viewModel.isSaving
                ) { value in
                    Task {
                        if await viewModel.update(kind: kind, value: value) {
                            path.removeLast()
                        }
                    }
                }
            }
            .alert(item: $confirmation) { item in
                switch item {
                case .deleteAccount:
                    Alert(
                        title: Text("Delete Account?"),
                        message: Text("This permanently deletes your account and cannot be undone."),
                        primaryButton: .destructive(Text("Delete Account")) {
                            Task { await viewModel.deleteAccount() }
                        },
                        secondaryButton: .cancel()
                    )
                case .logOut:
                    Alert(
                        title: Text("Log Out?"),
                        message: Text("You will need to sign in again to access your account."),
                        primaryButton: .destructive(Text("Log Out")) {
                            Task { await viewModel.logOut() }
                        },
                        secondaryButton: .cancel()
                    )
                }
            }
        }
    }

    private func handle(_ action: ProfilePageAction) {
        switch action {
        case .displayName:
            path.append(.displayName)
        case .email:
            path.append(.email)
        case .password:
            path.append(.password)
        case .deleteAccount:
            confirmation = .deleteAccount
        case .logOut:
            confirmation = .logOut
        }
    }

    private func initialValue(for kind: ProfileEditorKind) -> String {
        guard let user = viewModel.user else { return "" }
        return switch kind {
        case .displayName: user.displayName
        case .email: user.email
        case .password: ""
        }
    }
}

private enum Confirmation: String, Identifiable {
    case deleteAccount
    case logOut

    var id: String { rawValue }
}
