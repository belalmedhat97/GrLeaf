//
//  WelcomeHeader.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/04/2026.
//

import SwiftUI

struct Welcome: View {
    private var model: WelcomeModel

    init(_ model: WelcomeModel) {
        self.model = model
    }
    var body: some View {
        HStack {
            VStack {
                Atoms.Labels.primary(model.primarylabelModel)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom, Tokens.Layout.size(.twelve))

                Atoms.Labels.primary(model.secondarylabelModel)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 20)
            if let circularImageModel = model.circularImageModel {
                Atoms.Images.circular(circularImageModel)
                    .padding(.bottom, Tokens.Layout.size(.twentyFour))
            }
        }
    }
}

#Preview {
    let circularImageModel: CircularImageModel = .init(url: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                                                       size: CGSize(width: Tokens.Layout.size(.thirtyTwo),
                                                height: Tokens.Layout.size(.thirtyTwo)))
    let primarylabelModel: BasicLabelModel =  .init(text: "Create Account",
                               style: .primary,
                               isMultiline: true,
                                                    multilineTextAlignment: .leading)
    
    let secondarylabelModel: BasicLabelModel = .init(text: "Join our community of plant lovers and start tracking your green collection.",
                                style: .secondary,
                                isMultiline: true,
                                                     multilineTextAlignment: .leading)
    Welcome(.init(circularImageModel: circularImageModel,
                  primarylabelModel: primarylabelModel,
                  secondarylabelModel: secondarylabelModel))
}
