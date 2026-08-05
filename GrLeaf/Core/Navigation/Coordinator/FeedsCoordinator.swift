//
//  FeedsCoordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 11/07/2026.
//

import Foundation
enum FeedsRoutes: Hashable {
    case familyDetails(FamilyInfoScreenModel)
    case plantDetails(String)
    case seeAll(SeeAllPageType)
}

enum FeedsSheets: Identifiable, Hashable {
    var id: String {
        switch self {
        case .filter: return "filter"
        }
    }
    
    case filter
}

final class FeedsCoordinator {
    var router: FeedsRouter
    init(router: FeedsRouter) {
        self.router = router
    }
    
    func navigate(to route: FeedsRoutes) {
        switch route {
        case .familyDetails(let info):
            router.push(.familyDetails(info))
        case .plantDetails(let id):
            router.push(.plantDetails(id))
        case .seeAll(let type):
            router.push(.seeAll(type))
        }
    }
    
    func presnt(screen: FeedsSheets, onDismiss: (() -> Void)? = nil) {
        switch screen {
        case .filter:
            router.presentSheet(screen, onDismiss: onDismiss)
        }
    }
    
    func dismiss() {
        self.router.dismissSheet()
    }
}
