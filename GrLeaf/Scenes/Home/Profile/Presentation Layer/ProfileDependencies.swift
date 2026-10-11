import NetworkKit

protocol ProfileDependencies {
    var useCase: ProfileUseCase { get }
    var sessionManager: SessionManager { get }
    var appState: AppState { get }
}

struct ProfileDependenciesImpl: ProfileDependencies {
    let appContainer: AppDependencies

    var useCase: ProfileUseCase {
        ProfileUseCaseImpl(provider: ProfileDataProviderImpl(client: appContainer.client))
    }

    var sessionManager: SessionManager {
        SessionManagerImpl(tokenManager: SecretsManagerImpl(key: .userToken))
    }

    var appState: AppState {
        appContainer.appState
    }
}
