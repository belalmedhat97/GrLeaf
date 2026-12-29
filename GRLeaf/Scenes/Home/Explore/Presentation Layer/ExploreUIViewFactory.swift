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
        case .familyDetails(let info):
            FamilyDetailsView(
                .init(
                    FamilyDependenciesImpl(
                        info: info,
                        appContainer: appContainer,
                        openPlant: {
                            appContainer.tabRouter.pushExplore(.plantDetails(String($0)))
                        }
                    )
                )
            )
        case .genusDetails(let genus):
            SeeAllView(
                .init(exploreSeeAllDependencies(type: .plantsByGenus(genus)))
            )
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
            SeeAllView(
                .init(exploreSeeAllDependencies(type: type))
            )
        }
    }

    private func exploreSeeAllDependencies(type: SeeAllPageType) -> SeeAllViewDependenciesImpl {
        SeeAllViewDependenciesImpl(
            type: type,
            appContainer: appContainer,
            navigation: .init(
                openPlant: {
                    appContainer.tabRouter.pushExplore(.plantDetails(String($0)))
                },
                openFamily: { family in
                    appContainer.tabRouter.pushExplore(
                        .familyDetails(
                            .init(
                                id: String(family.id),
                                name: family.name,
                                slug: family.slug,
                                division: family.division
                            )
                        )
                    )
                },
                openGenus: { genus in
                    appContainer.tabRouter.pushExplore(
                        .genusDetails(
                            genus.slug.isEmpty ? genus.genusName : genus.slug
                        )
                    )
                },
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
