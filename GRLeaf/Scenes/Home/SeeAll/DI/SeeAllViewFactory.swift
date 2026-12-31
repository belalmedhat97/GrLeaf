import SwiftUI
import UIComponentsKit

struct SeeAllNavigation {
    let openPlant: (Int) -> Void
    let openFamily: (FamilyCardModel) -> Void
    let openGenus: (GenusCardModel) -> Void
    let openContinent: (Continent) -> Void
}

enum SeeAllPageType: Hashable {
    case plants
    case family
    case genus
    case continent

    var configuration: SeeAllConfiguration {
        switch self {
        case .plants:
            .init(title: String(localized: "All Plants"), searchPlaceholder: String(localized: "Search Plants"),
                  supportsFilters: true)
        case .family:
            .init(title: String(localized: "All Families"), searchPlaceholder: String(localized: "Search Families"))
        case .genus:
            .init(title: String(localized: "All Genera"), searchPlaceholder: String(localized: "Search Genera"))
        case .continent:
            .init(title: String(localized: "All Continents"), searchPlaceholder: String(localized: "Search Continents"))
        }
    }
}

struct SeeAllConfiguration {
    let title: String
    let searchPlaceholder: String?
    var supportsFilters = false
}

@MainActor
struct SeeAllViewFactory {
    let type: SeeAllPageType
    let appContainer: AppDependencies
    let navigation: SeeAllNavigation

    init(type: SeeAllPageType, appContainer: AppDependencies, navigation: SeeAllNavigation? = nil) {
        self.type = type
        self.appContainer = appContainer
        self.navigation = navigation ?? SeeAllNavigation(
            openPlant: { appContainer.tabRouter.push(FeedsRoutes.plantDetails(String($0))) },
            openFamily: { appContainer.tabRouter.push(.classifiedPlants(.family($0))) },
            openGenus: { appContainer.tabRouter.push(.classifiedPlants(.genus($0))) },
            openContinent: { appContainer.tabRouter.push(.classifiedPlants(.continent($0))) }
        )
    }

    private var useCase: SeeAllUseCase {
        SeeAllUseCaseImpl(repository: SeeAllRepositoryImpl(provider: SeeAllProviderImpl(client: appContainer.client)))
    }

    @ViewBuilder
    func makeScreen() -> some View {
        switch type {
        case .plants:
            SeeAllView(model(PlantsDataSource(useCase: useCase))) { item in
                Molecules.Cards.plant(item).onTapGesture { navigation.openPlant(item.id) }
            }
        case .family:
            SeeAllView(model(FamiliesDataSource(useCase: useCase))) { item in
                Molecules.Cards.family(item).onTapGesture { navigation.openFamily(item) }
            }
        case .genus:
            SeeAllView(model(GeneraDataSource(useCase: useCase))) { item in
                Molecules.Cards.genus(item).onTapGesture { navigation.openGenus(item) }
            }
        case .continent:
            SeeAllView(model(ContinentsDataSource())) { item in
                Molecules.Cards.continent(item) { navigation.openContinent(item) }
            }
        }
    }

    private func model<Source: SeeAllDataSource>(_ source: Source) -> SeeAllViewModel<Source.Item> {
        SeeAllViewModel(source: source, type: type) { filters, apply in
            appContainer.tabRouter.presentSheet(.filter(filters, type)) { result in
                if case .success(let value) = result, let selected = value as? [String: String] {
                    apply(selected)
                }
            }
        }
    }
}
