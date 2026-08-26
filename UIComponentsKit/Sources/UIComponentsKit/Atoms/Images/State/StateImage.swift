//
//  ViewStateIcon.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/08/2026.
//
import SwiftUI

struct StateImage: View {
    private let model: StateImageModel
    init(_ model: StateImageModel) {
        self.model = model
    }

    var body: some View {
        RoundedRectangle(cornerRadius: model.cornerRadius)
            .fill(model.background)
            .frame(width: model.size, height: model.size)
            .overlay {
                Image(systemName: model.systemName)
                    .font(.system(size: model.size * 0.4))
                    .foregroundStyle(model.foreground)
            }
    }
}
#Preview {
    let model = StateImageModel(systemName: "leaf", size: 80,
                                   background: .green, foreground: .green)
    StateImage(model)
}


