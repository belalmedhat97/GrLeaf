//
//  RootView.swift
//  GrLeaf
//
//  Created by belal medhat on 17/02/2026.
//

import SwiftUI
import NetworkKit

struct RootView: View {
    @Bindable var viewModel: RootViewModel
    private let factory: RootViewFactory
    init(_ viewModel: RootViewModel,
         factory: RootViewFactory) {
        self.viewModel = viewModel
        self.factory = factory
    }
    var body: some View {
        Group {
            factory.makeScreen(viewModel.appState.currentFlow)
        }
        .animation(.default,
                   value: viewModel.appState.currentFlow)
    }
}


#Preview {
    let appContainer = AppContainer()
    RootView(.init(RootDependenciesImpl(appState: appContainer.appState)),
             factory: RootViewFactory(appContainer: appContainer))
}

