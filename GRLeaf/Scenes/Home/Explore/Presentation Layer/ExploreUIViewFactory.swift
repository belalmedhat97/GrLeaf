//
//  ExploreUIViewFactory.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import SwiftUI
import UIComponentsKit

struct ExploreUIViewFactory {
    let appContainer: AppDependencies

    init(appContainer: AppDependencies) {
        self.appContainer = appContainer
    }

    @ViewBuilder
    func makeScreen(_ screen: ExploreRoutes) -> some View {
        switch screen {
        case .plantDetails(let id):
            PlantDetailsView(
                .init(PlantDetailsDependenciesImpl(appContainer: appContainer, id: id))
            )
        case .classifiedPlants(let selection):
            ClassifiedPlantsView(selection: selection, appContainer: appContainer) { id in
                appContainer.tabRouter.pushExplore(.plantDetails(String(id)))
            }
        case .continentDetails(let continent):
            ContinentDetailsView(
                .init(
                    ContinentDetailsDependenciesImpl(
                        continent: continent,
                        appContainer: appContainer
                    )
                )
            )
        case .seeAll(let type):
            seeAllFactory(type: type).makeScreen()
        }
    }

    private func seeAllFactory(type: SeeAllPageType) -> SeeAllViewFactory {
        SeeAllViewFactory(
            type: type,
            appContainer: appContainer,
            navigation: .init(
                openPlant: {
                    appContainer.tabRouter.pushExplore(.plantDetails(String($0)))
                },
                openFamily: { appContainer.tabRouter.pushExplore(.classifiedPlants(.family($0))) },
                openGenus: { appContainer.tabRouter.pushExplore(.classifiedPlants(.genus($0))) },
                openContinent: {
                    appContainer.tabRouter.pushExplore(.continentDetails($0))
                }
            )
        )
    }

    @ViewBuilder
    func makeSheet(_ sheet: FeedsSheets) -> some View {
        switch sheet {
        case .filter(let selectedFilters, let type):
            FilterView(
                .init(
                    screenType: type,
                    selectedFilters: selectedFilters,
                    router: appContainer.tabRouter
                )
            )
        }
    }
}
