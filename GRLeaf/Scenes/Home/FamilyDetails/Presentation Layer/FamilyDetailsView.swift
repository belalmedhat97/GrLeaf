//
//  FamilyDetailsView.swift
//  GrLeaf
//
//  Created by belal medhat on 28/06/2026.
//

import SwiftUI
import UIComponentsKit
struct FamilyDetailsView: View {
    @Bindable private var viewModel: FamilyDetailsViewModel
    init(_ viewModel: FamilyDetailsViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Pages.Screens.familyDetails(
            viewModel.familyInformation,
            onSelectPlant: viewModel.openPlant
        )
        .task { await viewModel.getDetails() }
    }
}

#Preview {
    let screenInfo = FamilyInfoScreenModel(id: "1",
                                           name: "family name",
                                           slug: "family",
                                           division: "Divison")
    FamilyDetailsView(.init(FamilyDependenciesImpl(info: screenInfo,
                                                   appContainer: AppContainer())))
}
