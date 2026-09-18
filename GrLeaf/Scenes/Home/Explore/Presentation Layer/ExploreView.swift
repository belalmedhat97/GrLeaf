//
//  ExploreView.swift
//  GrLeaf
//
//  Created by belal medhat on 07/09/2026.
//

import SwiftUI
import UIComponentsKit
struct ExploreView: View {
    private let viewModel: ExploreViewModel
    init(_ viewModel: ExploreViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Pages.Screens.explore(viewModel.exploreInformation)
    }
}

#Preview {
    ExploreView(.init(ExploreDependeciesImpl()))
}
