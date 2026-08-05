//
//  SeeAllPageDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
import NetworkKit
enum SeeAllPageType {
    case plant
    case family
}
protocol SeeAllViewDependencies {
    var seeAllUseCase: SeeAllUseCase { get }
    var type: SeeAllPageType { get }
}
struct SeeAllViewDependenciesImpl: SeeAllViewDependencies {
    var seeAllUseCase: SeeAllUseCase {
            let provider = PlantsFeedProviderImpl(client: client)
            let repo = SeeAllRepositoryImpl(provider: provider)
            return SeeAllUseCaseImpl(repository: repo)
    }
    var client: NetworkClient
    let type: SeeAllPageType
    init(type: SeeAllPageType,
         client: NetworkClient) {
        self.type = type
        self.client = client
    }
    
    
}
