//
//  GrLeafApp.swift
//  GrLeaf
//
//  Created by belal medhat on 18/12/2025.
//

import SwiftUI
import NetworkKit
@main
struct GrLeafApp: App {
    @State private var coordinator = Coordinator()

    var body: some Scene {
        WindowGroup {
            RootView()
            .environment(coordinator)
        }
    }
}
