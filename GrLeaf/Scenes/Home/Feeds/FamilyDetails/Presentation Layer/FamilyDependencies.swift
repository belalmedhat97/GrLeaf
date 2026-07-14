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
}
struct FamilyDependenciesImpl: FamilyDependencies {
        
    var authCoordinator: AuthCoordinator {
        return AuthCoordinator(router: AuthRouter())
    }
    var familyDetailsUseCase: FamilyDetailsUseCase {
        let provider = FamilyDetailsProviderImpl(client: appContainer.client)
        let repo = FamilyDetailsRepositoryImpl(provider: provider)
        return FamilyDetailsUseCaseImpl(repository: repo)
    }
    
    var info: FamilyInfoScreenModel
    var appContainer: AppDependencies
    init(info: FamilyInfoScreenModel,
         appContainer: AppDependencies) {
        self.info = info
        self.appContainer = appContainer
    }
}

struct FamilyInfoScreenModel: Hashable {
    let id: String
    let name: String
    let slug: String
}
