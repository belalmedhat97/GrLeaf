//
//  FamilyDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 10/07/2026.
//

import Foundation
protocol FamilyDependencies {
    var authCoordinator: AuthCoordinator { get }
    var familyDetailsUseCase: FamilyDetailsUseCase { get }
    var info: FamilyInfoScreenModel { get }
    var openPlant: (Int) -> Void { get }
}
struct FamilyDependenciesImpl: FamilyDependencies {
        
    var info: FamilyInfoScreenModel
    var appContainer: AppDependencies
    var authCoordinator: AuthCoordinator
    var familyDetailsUseCase: FamilyDetailsUseCase
    var openPlant: (Int) -> Void

    init(
        info: FamilyInfoScreenModel,
        appContainer: AppDependencies,
        openPlant: @escaping (Int) -> Void = { _ in }
    ) {
        self.info = info
        self.appContainer = appContainer
        self.openPlant = openPlant
        self.authCoordinator = AuthCoordinator(router: AuthRouter())
        let provider = FamilyDetailsProviderImpl(client: appContainer.client)
        let repo = FamilyDetailsRepositoryImpl(provider: provider)
        self.familyDetailsUseCase = FamilyDetailsUseCaseImpl(repository: repo)
        
    }
}

struct FamilyInfoScreenModel: Hashable {
    let id: String
    let name: String
    let slug: String
    let division: String?
}
