//
//  FeaturedCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/05/2026.
//

import SwiftUI

struct FeaturedCard: View {
    private let model: FeaturedCardModel
    init(_ model: FeaturedCardModel) {
        self.model = model
    }
    var body: some View {
        GeometryReader { innerSpace in
            ZStack(alignment: .bottom) {
                RemoteCachedImage(
                    url: model.iconUrl!,
                    content: { image in
                        image
                            .resizable()
                            .scaledToFill()
                    },
                    placeholder: {
                        Image(systemName: "leaf")
                    }
                )
                .frame(width: innerSpace.size.width,
                        height: innerSpace.size.height)
                .zIndex(0)
                VStack() {
                    BasicLabel(.init(text: model.title,
                                     style: .caption))
                    Spacer()
                }.padding(20)
                    .frame(width: innerSpace.size.width,
                        height: innerSpace.size.height * 0.2, alignment: .leading)
                    .background(.ultraThinMaterial,
                                in:  RoundedRectangle(cornerRadius: Tokens.Layout.radius(.eight)))
                    .zIndex(1)
            }.frame(width: innerSpace.size.width,
                    height: innerSpace.size.height)
        }.background(Color.white)
            .clipShape(
                RoundedRectangle(cornerRadius: Tokens.Layout.radius(.eight))
            )
            .shadow(
                color: .black,
                radius: 1,
                x: 0.2,
                y: 0.5
            )
        
    }
}

#Preview {
    FeaturedCard(.init(iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                       title: "Monstera Deliciosa"))
    .frame(width: 200, height: 300, alignment: .center)
}
