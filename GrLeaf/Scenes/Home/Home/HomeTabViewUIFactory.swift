//
//  HomeTabViewUIFactory.swift
//  GrLeaf
//
//  Created by belal medhat on 13/07/2026.
//

import Foundation
import Foundation
import SwiftUI
struct HomeTabViewUIFactory {
    private let appContainer: AppDependencies
    init(appContainer: AppDependencies) {
        self.appContainer = appContainer
    }
    @ViewBuilder
    func makeScreen(_ screen: FeedsRoutes) -> some View {
        switch screen {
        case .plantDetails(let id):
            PlantDetailsView(.init(PlantDetailsDependenciesImpl(appContainer: appContainer, id: id)))
        case .familyDetails(let info):
            FamilyDetailsView(.init(FamilyDependenciesImpl(info: info, appContainer: appContainer)))
        case .seeAll(let type):
            SeeAllView(.init(SeeAllViewDependenciesImpl(type: type, client: appContainer.client)))
        }
    }
    
    @ViewBuilder
    func makeSheet(_ sheet: FeedsSheets) -> some View {
        switch sheet {
        case .filter:
            EmptyView()
        }
    }
}
