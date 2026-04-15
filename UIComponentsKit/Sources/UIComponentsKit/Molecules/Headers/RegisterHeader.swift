//
//  RegisterHeader.swift
//  UIComponentsKit
//
//  Created by belal medhat on 14/01/2026.
//

import SwiftUI

struct RegisterHeader: View {
    private let model: BasicHeaderModel

    init(_ model: BasicHeaderModel) {
        self.model = model
    }

    var body: some View {
        BasicHeader(model)
    }
}

#Preview {
    
    let roundedImageModel: RoundedImageModel = .init(
        image: Tokens.Icons.Leafs.green,
        imageSize: CGSize(width: Tokens.Layout.size(.sixteen),
                          height: Tokens.Layout.size(.sixteen)),
        cornerRadius: Tokens.Layout.Components.appAvatarCornerRadius,
        backgroundSize: CGSize(
            width: Tokens.Layout.Components.appAvatarSize,
            height: Tokens.Layout.Components.appAvatarSize
        ),
        backgroundColor: Tokens.Colors.Backgrounds.lightGreen
    )

    let primarylabelModel: BasicLabelModel = .init(
        text: "Create Account",
        style: .primary,
        isMultiline: true
    )

    let secondarylabelModel: BasicLabelModel = .init(
        text: "Join our community of plant lovers and start tracking your green collection.",
        style: .secondary,
        isMultiline: true
    )

    RegisterHeader(
        .init(
            roundedImageModel: roundedImageModel,
            primarylabelModel: primarylabelModel,
            secondarylabelModel: secondarylabelModel
        )
    )
}
