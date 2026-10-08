import SwiftUI

struct ContinentPlantsTemplate: View {
    private let state: ViewState<GenericHorizontalSectionModel<FeaturedCardModel>>
    private let onSelect: (FeaturedCardModel) -> Void
    private let onSeeAll: () -> Void

    init(
        _ state: ViewState<GenericHorizontalSectionModel<FeaturedCardModel>>,
        onSelect: @escaping (FeaturedCardModel) -> Void = { _ in },
        onSeeAll: @escaping () -> Void = {}
    ) {
        self.state = state
        self.onSelect = onSelect
        self.onSeeAll = onSeeAll
    }

    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.horizontalSection(.plants))
        case .loaded(let plants):
            GenericHorizontalSection(plants) { plant in
                FeaturedCard(plant)
                    .onTapGesture { onSelect(plant) }
            } onHeaderTap: {
                onSeeAll()
            }
        case .empty(let state), .failed(let state):
            ViewStateCard(state)
        }
    }
}
