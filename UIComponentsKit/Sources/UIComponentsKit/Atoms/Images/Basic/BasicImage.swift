//
//  BasicImage.swift
//  UIComponentsKit
//
//  Created by belal medhat on 29/12/2025.
//

import SwiftUI

struct BasicImage: View {
    private var model: BasicImageModel
    init(_ model: BasicImageModel) {
        self.model = model
    }
    var body: some View {
        ZStack {
            Image(model.image)
                .resizable()
                .scaledToFit()
                .frame(width: model.size.width,
                       height: model.size.height)
                .background(Color(model.backgroundColor))
        }
    }
}

#Preview {
    BasicImage(.init(image: .leafGreen,
                           imageSize: CGSize(width: 80,
                                             height: 80),
                      backgroundColor: .clear))
}
