//
//  RoundedImage.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI

struct RoundedImage: View {
    private var model: RoundedImageModel
    init(_ model: RoundedImageModel) {
        self.model = model
    }
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: model.cornerRadius)
                .fill(model.backgroundColor)
                .frame(width: model.backgroundSize.width,
                       height: model.backgroundSize.height,
                       alignment: .center)

            Image(model.image)
                .resizable()
                .frame(width: model.size.width,
                       height: model.size.height)

        }.shadow(radius: 0, y: 1)

    }
}

#Preview {
    RoundedImage(.init(image: .leafGreen,
                           imageSize: CGSize(width: 36,
                                             height: 36),
                       cornerRadius: 28,
                       backgroundSize: CGSize(width: 80,
                                              height: 80),
                       backgroundColor: Tokens.Colors.Backgrounds.lightGreen))
}
