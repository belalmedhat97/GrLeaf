//
//  ExploreCoordinator.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import SwiftUI
import UIComponentsKit

enum ExploreRoutes: Hashable {
    case classifiedPlants(PlantClassification)
    case plantDetails(String)
    case continentDetails(Continent)
    case seeAll(SeeAllPageType)
}

extension MainTabViewRouter {
    func pushExplore(_ screen: ExploreRoutes) {
        explorePath.append(screen)
    }
}
