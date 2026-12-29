//
//  CleanArchitectureTests.swift
//  GrLeafTests
//
//  Created by belal medhat.
//

import Foundation
import Testing
import UIComponentsKit
@testable import GRLeaf

@Suite("Clean Architecture Boundary Tests")
struct CleanArchitectureTests {
    @Test("ForgotPasswordUseCase forwards email to repository protocol")
    func forgotPasswordForwardsEmail() async throws {
        let mockRepository = MockForgotPasswordRepository()
        let useCase = ForgotPasswordUseCaseImpl(forgotPasswordRepository: mockRepository)

        try await useCase.requestReset(for: "user@example.com")

        #expect(mockRepository.requestedEmails == ["user@example.com"])
    }

    @Test("RegisterUseCase maps through RegisterRepository using domain credentials")
    func registerUseCaseUsesDomainModels() async throws {
        let mockRepository = MockRegisterRepository()
        let useCase = RegisterUseCaseImpl(registerRepository: mockRepository)
        let credentials = SignInCredentials(email: "user@example.com", password: "secret")

        let entity = try await useCase.signIn(credentials)

        #expect(mockRepository.lastSignIn?.email == "user@example.com")
        #expect(entity.sessionToken == "token-123")
        #expect(entity.objectId == "user-1")
    }

    @Test("ProfileUseCase delegates operations to ProfileRepository")
    func profileUseCaseDelegates() async throws {
        let expectedUser = ProfileUser(
            id: "u1",
            displayName: "Ada",
            email: "ada@example.com",
            isEmailVerified: true
        )
        let mockRepository = MockProfileRepository(user: expectedUser)
        let useCase = ProfileUseCaseImpl(repository: mockRepository)

        let user = try await useCase.getCurrentUser()
        try await useCase.updateDisplayName("Grace", userID: "u1")
        try await useCase.logOut()

        #expect(user == expectedUser)
        #expect(mockRepository.updatedDisplayNames == ["Grace"])
        #expect(mockRepository.didLogOut)
    }

    @Test("ProfileViewModel logs out via use case and shows toast without SecretsManager")
    @MainActor
    func profileViewModelLogout() async {
        let appState = AppState()
        appState.isAuthenticated = true
        let toastManager = ToastManager()
        let mockUseCase = MockProfileUseCase()
        let viewModel = ProfileViewModel(
            MockProfileDependencies(
                useCase: mockUseCase,
                appState: appState,
                toastManager: toastManager
            )
        )

        await viewModel.logOut()

        #expect(mockUseCase.didLogOut)
        #expect(appState.isAuthenticated == false)
    }

    @Test("ProfileViewModel shows error toast via injected ToastManager when logout fails")
    @MainActor
    func profileViewModelLogoutFailureShowsToast() async {
        let appState = AppState()
        appState.isAuthenticated = true
        let toastManager = ToastManager()
        let mockUseCase = MockProfileUseCase(logOutError: TestFailure.sample)
        let viewModel = ProfileViewModel(
            MockProfileDependencies(
                useCase: mockUseCase,
                appState: appState,
                toastManager: toastManager
            )
        )

        await viewModel.logOut()

        #expect(appState.isAuthenticated == true)
        #expect(toastManager.toast.isShowing)
    }

    @Test("PlantDetailsUseCase filters countries by alpha3 codes in order")
    func plantDetailsFiltersCountries() async throws {
        let useCase = PlantDetailsUseCaseImpl(repository: MockPlantDetailsRepository())

        let countries = try await useCase.getCountries(by: ["EGY", "MISSING", "FRA"])

        #expect(countries.map(\.alpha3) == ["EGY", "FRA"])
    }

    @Test("ErrorMapper.mapWithCategory returns category without global mutable state")
    func errorMapperIsPure() {
        let apiMapped = ErrorMapper.mapWithCategory(
            APIError(error: "User not found", code: ParseErrorCode.userNotFound.rawValue)
        )
        let urlMapped = ErrorMapper.mapWithCategory(URLError(.notConnectedToInternet))

        #expect(apiMapped.category == .userNotFound)
        #expect(urlMapped.category == nil)
    }
}

// MARK: - Mocks

private enum TestFailure: LocalizedError {
    case sample

    var errorDescription: String? { "Sample failure" }
}

private final class MockForgotPasswordRepository: ForgotPasswordRepository {
    var requestedEmails: [String] = []

    func reset(for email: String) async throws {
        requestedEmails.append(email)
    }
}

private final class MockRegisterRepository: RegisterRepository {
    var lastSignIn: SignInCredentials?

    func signUp(_ credentials: SignUpCredentials) async throws -> SignUpEntity {
        SignUpEntity(objectId: "user-1", createdAt: "2026-01-01")
    }

    func signIn(_ credentials: SignInCredentials) async throws -> SignInEntity {
        lastSignIn = credentials
        return SignInEntity(
            objectId: "user-1",
            username: credentials.email,
            createdAt: "2026-01-01",
            updatedAt: "2026-01-01",
            sessionToken: "token-123"
        )
    }
}

private final class MockProfileRepository: ProfileRepository {
    let user: ProfileUser
    var updatedDisplayNames: [String] = []
    var didLogOut = false

    init(user: ProfileUser) {
        self.user = user
    }

    func getCurrentUser() async throws -> ProfileUser { user }
    func updateDisplayName(_ displayName: String, userID: String) async throws {
        updatedDisplayNames.append(displayName)
    }
    func updateEmail(_ email: String, userID: String) async throws {}
    func updatePassword(_ password: String, userID: String) async throws {}
    func deleteAccount(userID: String) async throws {}
    func logOut() async throws { didLogOut = true }
}

private final class MockProfileUseCase: ProfileUseCase {
    var didLogOut = false
    let logOutError: Error?

    init(logOutError: Error? = nil) {
        self.logOutError = logOutError
    }

    func getCurrentUser() async throws -> ProfileUser {
        ProfileUser(id: "u1", displayName: "Ada", email: "ada@example.com", isEmailVerified: true)
    }
    func updateDisplayName(_ displayName: String, userID: String) async throws {}
    func updateEmail(_ email: String, userID: String) async throws {}
    func updatePassword(_ password: String, userID: String) async throws {}
    func deleteAccount(userID: String) async throws {}
    func logOut() async throws {
        if let logOutError { throw logOutError }
        didLogOut = true
    }
}

private struct MockProfileDependencies: ProfileDependencies {
    let useCase: ProfileUseCase
    let appState: AppState
    let toastManager: ToastManager
}

private struct MockPlantDetailsRepository: PlantDetailsRepository {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity {
        fatalError("Not used in this test")
    }

    func getCountries() async throws -> [CountryEntity] {
        [
            CountryEntity(country: "France", alpha2: "FR", alpha3: "FRA", latitude: 46.2, longitude: 2.2),
            CountryEntity(country: "Egypt", alpha2: "EG", alpha3: "EGY", latitude: 26.8, longitude: 30.8)
        ]
    }
}
