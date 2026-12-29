//
//  OnboardingView.swift
//  GrLeaf
//
//  Created by belal medhat on 19/12/2025.
//

import SwiftUI
import UIComponentsKit
struct OnboardingView: View {
    @Bindable private var viewModel: OnboardingViewModel
    private let factory: OnboardingUIViewFactory

    init(_ viewModel: OnboardingViewModel,
         factory: OnboardingUIViewFactory) {
        self.viewModel = viewModel
        self.factory = factory
    }
    var body: some View {
        NavigationStack(path: $viewModel.coordinator.router.path) {
            GeometryReader { content in
                ZStack {
                    VStack {
                        ZStack {
                            Atoms.Images.primary(viewModel.normalImageModel)
                                .frame(width: content.size.width, height: content.size.height/2)
                                .background(Tokens.Colors.Backgrounds.lightPink)
                                .cornerRadius(Tokens.Layout.radius(.twenty) * 2, corners: [.bottomLeft, .bottomRight])
                                .shadow(radius: 5, y: 1)
                        }
                        VStack() {
                            Atoms.Labels.primary(viewModel.primarylabelModel)
                            Spacer(minLength: Tokens.Layout.size(.twentyFour) + 2)
                            Atoms.Labels.primary(viewModel.secondarylabelModel)
                            Spacer(minLength: Tokens.Layout.size(.sixtyFour) - 4)
                            Atoms.Buttons.primary(viewModel.buttonModel) {
                                viewModel.handleButtonTap()
                            }
                        }.padding(EdgeInsets(top: Tokens.Layout.size(.sixtyFour),
                                             leading: Tokens.Layout.size(.thirtyTwo),
                                             bottom: Tokens.Layout.size(.eighty),
                                             trailing: Tokens.Layout.size(.thirtyTwo)))
                    }
                    Atoms.Images.rounded(viewModel.roundedImageModel)
                }.frame(width: content.size.width,
                        height: content.size.height,
                        alignment: .top)
                .navigationDestination(for: Screens.self) { screen in
                    factory.makeScreen(screen)
                }
                .fullScreenCover(item: $viewModel.coordinator.router.sheet) { sheet in
                    factory.makeSheet(sheet)
                }
            }.ignoresSafeArea()
                
        }
    }
}

#Preview {
    OnboardingView(OnboardingViewModel(OnboardingDependenciesImpl(appState: AppState())), factory: OnboardingUIViewFactory(appContainer: AppContainer()))
}
