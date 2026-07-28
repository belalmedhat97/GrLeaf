//
//  PlantDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 23/07/2026.
//

import Foundation
import NetworkKit
protocol PlantDetailsDependencies {
    var plantDetailsUseCase: PlantDetailsUseCase { get }
    var uiMapper: PlantDetailsUIMapper { get set }
    var id: String { get }
}

struct PlantDetailsDependenciesImpl: PlantDetailsDependencies {
    var uiMapper: PlantDetailsUIMapper = PlantDetailsUIMapper()
    
    var plantDetailsUseCase: PlantDetailsUseCase {
        let provider = PlantDetailsProviderImpl(client: client)
        let repo = PlantDetailsRepositoryImpl(provider: provider)
        return PlantDetailsUseCaseImpl(repository: repo)
    }
    var client: NetworkClient
    var id: String
    init(appContainer: AppDependencies, id: String) {
        self.client = appContainer.client
        self.id = id
    }
}
