import SwiftUI

struct ContinentPlantsTemplate: View {
    private let state: ViewState<ContinentPlantsSectionModel>

    init(_ state: ViewState<ContinentPlantsSectionModel>) {
        self.state = state
    }

    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.horizontalSection(.plants))
        case .loaded(let model):
            ContinentPlantsSection(model)
        case .empty(let state), .failed(let state):
            ViewStateCard(state)
        }
    }
}
