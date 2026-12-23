//
//  ProfileViewModel.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import UIComponentsKit

@MainActor
@Observable
final class ProfileViewModel {
    var pageModel = ProfilePageModel(state: .loading)
    var isSaving = false

    private(set) var user: ProfileUser?
    private let dependencies: ProfileDependencies
    private var loadTask: Task<Void, Never>?

    init(_ dependencies: ProfileDependencies) {
        self.dependencies = dependencies
    }

    func loadIfNeeded() {
        guard user == nil, loadTask == nil else { return }
        startLoading()
    }

    func reload() async {
        startLoading()
        await loadTask?.value
    }

    func update(kind: ProfileEditorKind, value: String) async -> Bool {
        guard let user, !isSaving else { return false }
        isSaving = true
        defer { isSaving = false }

        do {
            switch kind {
            case .displayName:
                try await dependencies.useCase.updateDisplayName(value, userID: user.id)
            case .email:
                try await dependencies.useCase.updateEmail(value, userID: user.id)
            case .password:
                try await dependencies.useCase.updatePassword(value, userID: user.id)
            }
            if kind == .password {
                try clearStoredCredentials()
                ToastManager.shared.show(message: successMessage(for: kind), type: .success)
                dependencies.appState.isAuthenticated = false
            } else {
                await reloadAfterUpdate()
                ToastManager.shared.show(message: successMessage(for: kind), type: .success)
            }
            return true
        } catch {
            ToastManager.shared.show(message: error.localizedDescription, type: .error)
            return false
        }
    }

    func logOut() async {
        do {
            try await dependencies.useCase.logOut()
            try clearStoredCredentials()
            dependencies.appState.isAuthenticated = false
        } catch {
            ToastManager.shared.show(message: error.localizedDescription, type: .error)
        }
    }

    func deleteAccount() async {
        guard let user else { return }
        do {
            try await dependencies.useCase.deleteAccount(userID: user.id)
            try clearStoredCredentials()
            dependencies.appState.isAuthenticated = false
        } catch {
            ToastManager.shared.show(message: error.localizedDescription, type: .error)
        }
    }

    private func clearStoredCredentials() throws {
        try dependencies.secretsManager.clear(for: .userToken)
        try dependencies.secretsManager.clear(for: .userObjectID)
    }

    private func startLoading() {
        guard loadTask == nil else { return }
        pageModel.state = .loading
        loadTask = Task { [weak self] in
            guard let self else { return }
            await self.load()
            self.loadTask = nil
        }
    }

    private func load() async {
        do {
            let user = try await dependencies.useCase.getCurrentUser()
            self.user = user
            pageModel.state = .loaded(makeContent(user))
        } catch {
            pageModel.state = .failed(
                .init(title: "Unable to Load Profile", body: error.localizedDescription, icon: .server)
            )
        }
    }

    private func reloadAfterUpdate() async {
        do {
            let user = try await dependencies.useCase.getCurrentUser()
            self.user = user
            pageModel.state = .loaded(makeContent(user))
        } catch {
            pageModel.state = .failed(
                .init(title: "Unable to Refresh Profile", body: error.localizedDescription, icon: .server)
            )
        }
    }

    private func makeContent(_ user: ProfileUser) -> ProfilePageContent {
        .init(
            displayName: user.displayName,
            email: user.email,
            isEmailVerified: user.isEmailVerified
        )
    }

    private func successMessage(for kind: ProfileEditorKind) -> String {
        switch kind {
        case .displayName: "Display name updated"
        case .email: "Email updated. Check your inbox to verify it."
        case .password: "Password updated"
        }
    }
}
