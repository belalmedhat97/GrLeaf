//
//  InfoLabel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/03/2026.
//

import SwiftUI

// A composed label that combines image and text atoms.
struct InfoLabel: View {
    private let model: InfoLabelModel
    init(_ model: InfoLabelModel) {
        self.model = model
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: Tokens.Layout.size(.sixteen)) {
            if let icon = model.icon {
                RoundedImage(icon)
            }
            VStack(alignment: .leading, spacing: 4) {
                BasicLabel(.init(text: model.title,
                                 style: model.titleStyle,
                                 multilineTextAlignment: .leading))
                BasicLabel(.init(text: model.subtitle,
                                 style: model.subtitleStyle,
                                 multilineTextAlignment: .leading))
            }
        }.padding(.vertical, 8)
    }
}

#Preview {
    let roundedImageModel: RoundedImageModel = .init(image: Tokens.Icons.Objects.Generics.shield,
                                                     imageSize: CGSize(width: Tokens.Layout.size(.sixteen),
                                                                       height: Tokens.Layout.size(.sixteen)),
                                                     cornerRadius: Tokens.Layout.radius(.eight),
                                                     backgroundSize: CGSize(width: Tokens.Layout.Components.avatarThumb,
                                                                            height: Tokens.Layout.Components.avatarThumb),
                                                     backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
    InfoLabel(.init(icon: roundedImageModel,
                    title: "Belal",
                    subtitle: "Software Engineer",
                    titleStyle: .body,
                    subtitleStyle: .caption))
}
