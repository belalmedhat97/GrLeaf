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
    let ExploreViewModel: ExploreViewModel
    init(_ dependencies: HomeTabDependencies) {
        self.dependencies = dependencies
        self.feedsViewModel = .init(dependencies.feedsDependencies)
        self.feedsUIViewFactory = dependencies.feedsUIViewFactory
        self.ExploreViewModel = .init(dependencies.exploreDependencies)
    }
}
