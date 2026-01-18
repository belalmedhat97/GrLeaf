//
//  OnboardingViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 22/12/2025.
//

import UIComponentsKit
import SwiftUI
import Combine
final class OnboardingViewModel {
    var buttonModel: BasicButtonModel
    var roundedImageModel: RoundedImageModel
    var normalImageModel: BasicImageModel
    var primarylabelModel: BasicLabelModel
    var secondarylabelModel: BasicLabelModel

    private var cancellables = Set<AnyCancellable>()
    
    init() {
        buttonModel = BasicButtonModel(title: "Get Started", style: .primary)
        
        roundedImageModel = .init(image: Tokens.Icons.Leafs.green,
                                  imageSize: CGSize(width: Tokens.Layout.Components.appAvatarSize,
                                                    height: Tokens.Layout.Components.appAvatarSize),
                                  cornerRadius: Tokens.Layout.Components.appAvatarCornerRadius,
                                  backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
        
        normalImageModel = .init(image: Tokens.Icons.Flowers.pot,
                                 imageSize: CGSize(width: Tokens.Layout.size(.hundred) * 2, height: Tokens.Layout.size(.hundred) * 2))
        
        primarylabelModel =  .init(text: "Your Personal Plant Guide",
                                   style: .primary,
                                   isMultiline: true)
        
        secondarylabelModel = .init(text: "Identify, track, and care for your plants with confidence. Let's grow together.",
                                    style: .secondary,
                                    isMultiline: true)
        
        bind()
        

    }
    
    private func handleButtonTap() {
        print("✅ Parent ViewModel notified")
    }
    
    private func bind() {

        
        // 🔗 Connect child → parent
        buttonModel.onTap
            .sink { [weak self] in
                self?.handleButtonTap()
            }
            .store(in: &cancellables)
        
        
    }
}
