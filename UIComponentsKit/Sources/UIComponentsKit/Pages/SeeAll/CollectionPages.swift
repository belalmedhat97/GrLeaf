import SwiftUI

extension Pages.Screens {
    @MainActor public static func seeAll<Item: CollectionCardItem>(
        _ model: SeeAllPageModel<Item>,
        onSelect: @escaping (Item) -> Void,
        onLoadMore: @escaping (Item) -> Void
    ) -> some View {
        SeeAllPage(model) { item in
            item.card { onSelect(item) }
                .onAppear { onLoadMore(item) }
        }
    }

    @MainActor public static func classifiedPlants(
        title: String,
        subtitle: String,
        taxonomyHeader: FamilyHeaderModel?,
        model: SeeAllPageModel<PlantCardModel>,
        onSelect: @escaping (Int) -> Void,
        onLoadMore: @escaping (PlantCardModel) -> Void
    ) -> some View {
        ClassifiedPlantsPage(title: title, subtitle: subtitle, taxonomyHeader: taxonomyHeader, model: model) { plant in
            plant.card { onSelect(plant.id) }
                .onAppear { onLoadMore(plant) }
        }
    }
}
