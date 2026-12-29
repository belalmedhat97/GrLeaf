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
    var exploreDependencies: ExploreDependencies { get }
    var exploreUIViewFactory: ExploreUIViewFactory { get }
    var favoritesDependencies: FavoritesDependencies { get }
    var profileDependencies: ProfileDependencies { get }
}
struct HomeTabDependenciesImpl: HomeTabDependencies {
    var appContainer: AppDependencies
    let feedsUIViewFactory: FeedsUIViewFactory
    let feedsDependencies: FeedsDependencies
    let exploreDependencies: ExploreDependencies
    let exploreUIViewFactory: ExploreUIViewFactory
    let favoritesDependencies: FavoritesDependencies
    let profileDependencies: ProfileDependencies
    init(appContainer: AppDependencies) {
        self.appContainer = appContainer
        self.feedsDependencies = FeedsDependenciesImpl(appContainer: appContainer)
        self.exploreDependencies = ExploreDependenciesImpl(appContainer: appContainer)
        self.exploreUIViewFactory = ExploreUIViewFactory(appContainer: appContainer)
        self.feedsUIViewFactory = FeedsUIViewFactory(appContainer: appContainer)
        self.favoritesDependencies = FavoritesDependenciesImpl(appContainer: appContainer)
        self.profileDependencies = ProfileDependenciesImpl(appContainer: appContainer)

    }
}
