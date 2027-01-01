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
            .toast(viewModel.toast)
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
            Task { await viewModel.deleteAccount() }
        case .logOut:
            Task { await viewModel.logOut() }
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
