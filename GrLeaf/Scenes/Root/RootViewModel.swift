//
//  RootViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 22/02/2026.
//

import Foundation
import SwiftUI
@Observable
final class RootViewModel {
    var coordinator: RootCoordinator
    var factory: RootViewFactory

    init(coordinator: RootCoordinator) {
        self.coordinator = coordinator
        self.factory = RootViewFactory(coordinator: coordinator)
    }

    func getScreen(_ screen: Screens) -> some View {
        return factory.makeScreen(screen)
    }
}
