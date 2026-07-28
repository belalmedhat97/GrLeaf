//
//  PlantDetails.swift
//  GrLeaf
//
//  Created by belal medhat on 14/07/2026.
//

import SwiftUI
import UIComponentsKit
struct PlantDetailsView: View {
    private let viewModel: PlantDetailsViewModel
    init(_ viewModel: PlantDetailsViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        VStack {
            if let information = viewModel.information
            {
                Pages.Details.plant(information)
            }
        }.task {
            await self.viewModel.getDetails()
        }

    }
}

// MARK: - PREVIEW PROVIDER
struct PlantDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        PlantDetailsView(.init(PlantDetailsDependenciesImpl(appContainer: AppContainer(), id: "225420")))
    }
}
