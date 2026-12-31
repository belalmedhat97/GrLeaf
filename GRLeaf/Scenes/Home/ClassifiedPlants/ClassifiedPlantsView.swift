import SwiftUI
import UIComponentsKit

struct ClassifiedPlantsView: View {
    private let selection: PlantClassification
    private let openPlant: (Int) -> Void
    @State private var list: SeeAllViewModel<PlantCardModel>

    init(selection: PlantClassification, appContainer: AppDependencies, openPlant: @escaping (Int) -> Void) {
        self.selection = selection
        self.openPlant = openPlant
        let provider = SeeAllProviderImpl(client: appContainer.client)
        let useCase = SeeAllUseCaseImpl(repository: SeeAllRepositoryImpl(provider: provider))
        let source = ClassifiedPlantsDataSource(scope: selection, useCase: useCase)
        _list = State(initialValue: SeeAllViewModel(source: source, type: .plants) { filters, apply in
            appContainer.tabRouter.presentSheet(.filter(filters, .plants)) { result in
                if case .success(let value) = result, let selected = value as? [String: String] {
                    apply(selected)
                }
            }
        })
    }

    var body: some View {
        PaginatedContent(viewModel: list) {
            ClassifiedPlantsPage(title: selection.title, subtitle: selection.subtitle,
                                 taxonomyHeader: selection.taxonomyHeader, model: list.page) { plant in
                Molecules.Cards.plant(plant)
                    .onTapGesture { openPlant(plant.id) }
                    .onAppear { list.loadMore(after: plant) }
            }
        }
    }
}
