//
//  FamilyDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 13/07/2026.
//


import Foundation
protocol HomeTabDependencies {
    var appContainer: AppDependencies { get }
    var feedsDependencies: FeedsDependencies { get }
    var feedsUIViewFactory: FeedsUIViewFactory { get }
}
struct HomeTabDependenciesImpl: HomeTabDependencies {
        
    var appContainer: AppDependencies
    var feedsDependencies: FeedsDependencies {
        FeedsDependenciesImpl(appContainer: appContainer)
    }
    var feedsUIViewFactory: FeedsUIViewFactory {
        FeedsUIViewFactory(appContainer: appContainer)
    }
    init(appContainer: AppDependencies) {
        self.appContainer = appContainer
    }
}
