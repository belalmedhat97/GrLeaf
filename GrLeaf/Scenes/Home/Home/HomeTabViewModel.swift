//
//  HomeTabViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 13/07/2026.
//

import Foundation
@Observable
final class HomeTabViewModel {
    private let dependencies: HomeTabDependencies
    let feedsViewModel: FeedsViewModel
    let feedsUIViewFactory: FeedsUIViewFactory
    init(_ dependencies: HomeTabDependencies) {
        self.dependencies = dependencies
        self.feedsViewModel = .init(dependencies.feedsDependencies)
        self.feedsUIViewFactory = dependencies.feedsUIViewFactory
    }
}
