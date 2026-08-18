//
//  FilterView.swift
//  GrLeaf
//
//  Created by belal medhat on 10/08/2026.
//

import SwiftUI
import UIComponentsKit
struct FilterView: View {
    @State private var viewModel: FilterViewModel
    init(_ viewModel: FilterViewModel) {
        self._viewModel = .init(initialValue: viewModel)
    }
    var body: some View {
        ZStack() {
            Pages.Details.filter(viewModel.filterPageInformation)
        }
    }
}

#Preview {
    FilterView(.init(screenType: .plant,
                     selectedFilters: [:],
                     router: MainTabViewRouter()))
}
