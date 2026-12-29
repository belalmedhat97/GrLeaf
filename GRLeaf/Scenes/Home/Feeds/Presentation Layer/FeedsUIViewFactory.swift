//
//  FeedsUIViewFactory.swift
//  GrLeaf
//
//  Created by belal medhat on 10/07/2026.
//

import Foundation
import SwiftUI
import UIComponentsKit
struct FeedsUIViewFactory {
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
            FamilyDetailsView(
                .init(
                    FamilyDependenciesImpl(
                        info: info,
                        appContainer: appContainer,
                        openPlant: {
                            appContainer.tabRouter.push(.plantDetails(String($0)))
                        }
                    )
                )
            )
        case .seeAll(let type):
            SeeAllView(.init(SeeAllViewDependenciesImpl(type:  type, appContainer: appContainer)))
        case .search:
            SearchView(.init(SearchViewDependenciesImpl(appContainer: appContainer)))
        }
    }
    
    @ViewBuilder
    func makeSheet(_ sheet: FeedsSheets) -> some View {
        switch sheet {
        case .filter(let selectedFilters, let type):
            FilterView(.init(screenType: type,
                             selectedFilters: selectedFilters,
                             router: appContainer.tabRouter))
        }
    }
}
