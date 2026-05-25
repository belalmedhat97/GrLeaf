//
//  RegisterHeader.swift
//  UIComponentsKit
//
//  Created by belal medhat on 14/01/2026.
//

import SwiftUI

struct BasicHeader: View {
    private var model: BasicHeaderModel

    init(_ model: BasicHeaderModel) {
        self.model = model
    }

    var body: some View {
        VStack {
            if let roundedImageModel = model.roundedImageModel {
                Atoms.Images.rounded(roundedImageModel)
                    .frame(maxWidth: .infinity, alignment: model.imageAlignment.horizontalAlignment)
                    .padding(.bottom, Tokens.Layout.size(.twentyFour))
            }

            Atoms.Labels.primary(model.primarylabelModel)
                .multilineTextAlignment(model.primaryLabelAlignment.textAlignment)
                .frame(maxWidth: .infinity, alignment: model.primaryLabelAlignment.horizontalAlignment)
                .padding(.bottom, Tokens.Layout.size(.twelve))

            Atoms.Labels.primary(model.secondarylabelModel)
                .multilineTextAlignment(model.secondaryLabelAlignment.textAlignment)
                .frame(maxWidth: .infinity, alignment: model.secondaryLabelAlignment.horizontalAlignment)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

private extension BasicHeaderItemAlignment {
    var horizontalAlignment: Alignment {
        switch self {
        case .leading:
            return .leading
        case .center:
            return .center
        case .trailing:
            return .trailing
        }
    }

    var textAlignment: TextAlignment {
        switch self {
        case .leading:
            return .leading
        case .center:
            return .center
        case .trailing:
            return .trailing
        }
    }
}

#Preview {
    
    let roundedImageModel: RoundedImageModel = .init(image: Tokens.Icons.Leafs.green,
                              imageSize: CGSize(width: Tokens.Layout.size(.thirtyTwo),
                                                height: Tokens.Layout.size(.thirtyTwo)),
                                                     cornerRadius: Tokens.Layout.Components.appAvatarCornerRadius, backgroundSize: CGSize(width: Tokens.Layout.Components.appAvatarSize,
                                                                                                                                          height: Tokens.Layout.Components.appAvatarSize),
                              backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
    
    let primarylabelModel: BasicLabelModel =  .init(text: "Create Account",
                               style: .primary,
                               isMultiline: true)
    
    let secondarylabelModel: BasicLabelModel = .init(text: "Join our community of plant lovers and start tracking your green collection.",
                                style: .secondary,
                                isMultiline: true)
    BasicHeader(.init(roundedImageModel: roundedImageModel,
                           primarylabelModel: primarylabelModel,
                           secondarylabelModel: secondarylabelModel))
}
