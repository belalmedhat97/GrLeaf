//
//  CircularButton.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/06/2026.
//

import SwiftUI

struct CircularButton: View {
    private let model: CircularButtonModel
    init(_ model: CircularButtonModel) {
        self.model = model
    }
    var body: some View {
        Button(action: model.action) {
            model.image
                .resizable()
                .padding(Tokens.Layout.padding(.twelve))
                .background(Color.white.opacity(0.9))
                .foregroundStyle(Color.gray)
                .clipShape(Circle())
                .shadow(radius: 1)
                .frame(width: 40, height: 40, alignment: .center)
        }
    }
}

#Preview {
    CircularButton(.init(action: {},
                         image: Image(systemName: "heart")))
}
