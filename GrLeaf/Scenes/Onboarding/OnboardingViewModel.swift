//
//  OnboardingViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 22/12/2025.
//

import UIComponentsKit
import SwiftUI
import Combine
@Observable
final class OnboardingViewModel {
    var buttonModel: BasicButtonModel
    var roundedImageModel: RoundedImageModel
    var normalImageModel: BasicImageModel
    var primarylabelModel: BasicLabelModel
    var secondarylabelModel: BasicLabelModel
    var coordinator: AuthCoordinator
    var factory: OnboardingUIViewFactory
    var preferences: AppPreferences = UserDefaultsPreferences()
    private var cancellables = Set<AnyCancellable>()
    
    init(coordinator: AuthCoordinator, factory: OnboardingUIViewFactory) {
        buttonModel = BasicButtonModel(title: "Get Started", style: .primary)
        
        roundedImageModel = .init(image: Tokens.Icons.Leafs.green,
                                  imageSize: CGSize(width: Tokens.Layout.size(.sixteen),
                                                    height: Tokens.Layout.size(.sixteen)),
                                  cornerRadius: Tokens.Layout.Components.appAvatarCornerRadius,
                                  backgroundSize: CGSize(width: Tokens.Layout.Components.appAvatarSize,
                                                         height: Tokens.Layout.Components.appAvatarSize),
                                  backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
        
        normalImageModel = .init(image: Tokens.Icons.Flowers.pot,
                                 imageSize: CGSize(width: Tokens.Layout.size(.hundred) * 2, height: Tokens.Layout.size(.hundred) * 2))
        
        primarylabelModel =  .init(text: "Your Personal Plant Guide",
                                   style: .primary,
                                   isMultiline: true)
        
        secondarylabelModel = .init(text: "Identify, track, and care for your plants with confidence. Let's grow together.",
                                    style: .secondary,
                                    isMultiline: true)
        self.coordinator = coordinator
        self.factory = factory
        bind()
        

    }
    
    private func handleButtonTap() {
        print("✅ Parent ViewModel notified")
        self.preferences.isOnboarded = true
        self.coordinator.navigate(to: .register)
    }
    
    private func bind() {
        // 🔗 Connect child → parent
        buttonModel.onTap
            .sink { [weak self] in
                self?.handleButtonTap()
            }
            .store(in: &cancellables)
    }
    
    func getScreen(_ screen: Screens) -> some View {
        return factory.makeScreen(screen)
    }
    
    func getSheet(_ sheet: Sheets) -> some View {
        return factory.makeSheet(sheet)
    }
}
