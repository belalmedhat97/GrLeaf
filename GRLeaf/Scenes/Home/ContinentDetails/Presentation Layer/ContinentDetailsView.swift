//
//  ContinentDetailsView.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import SwiftUI
import UIComponentsKit

struct ContinentDetailsView: View {
    @State private var viewModel: ContinentDetailsViewModel

    init(_ viewModel: ContinentDetailsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        Pages.Screens.continentDetails(
            viewModel.pageModel,
            onSelectPlant: { viewModel.openPlant($0) },
            onSeeAllPlants: { viewModel.openAllPlants() }
        )
        .task {
            await viewModel.loadIfNeeded()
        }
    }
}

#Preview {
    NavigationStack {
        ContinentDetailsView(
            .init(
                ContinentDetailsDependenciesImpl(
                    continent: .asia,
                    useCase: PreviewContinentDetailsUseCase(),
                    router: MainTabViewRouter()
                )
            )
        )
    }
}

private struct PreviewContinentDetailsUseCase: ContinentDetailsUseCase {
    func getCountries(level1Codes: Set<String>) async throws -> [ContinentCountryEntity] {
        [
            .init(id: "JP", name: "Japan", distributionCodes: ["JAP"]),
            .init(id: "CN", name: "China", distributionCodes: ["CHC", "CHN"]),
            .init(id: "IN", name: "India", distributionCodes: ["IND"]),
            .init(id: "ID", name: "Indonesia", distributionCodes: ["JAW", "SUM"])
        ]
    }

    func getPlants(distributionCodes: [String]) async throws -> ContinentPlantsEntity {
        .init(plants: [], total: 335_407)
    }
}
