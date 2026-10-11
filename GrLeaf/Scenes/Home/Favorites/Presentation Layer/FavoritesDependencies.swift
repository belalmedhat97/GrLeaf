import Foundation
import NetworkKit

protocol FavoritesDependencies {
    var useCase: SeeAllUseCase { get }
    var router: MainTabViewRouter { get }
}

struct FavoritesDependenciesImpl: FavoritesDependencies {
    let useCase: SeeAllUseCase
    let router: MainTabViewRouter

    init(appContainer: AppDependencies) {
        let provider = SeeAllProviderImpl(client: appContainer.client)
        let repository = SeeAllRepositoryImpl(provider: provider)
        self.useCase = SeeAllUseCaseImpl(repository: repository)
        self.router = appContainer.tabRouter
    }
}
