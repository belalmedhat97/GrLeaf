//
//  NoBackgroundButton.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/01/2026.
//

import SwiftUI

struct NoBackgroundButton: View {
    private let model: NoBackgroundButtonModel
    init(_ model: NoBackgroundButtonModel) {
        self.model = model
    }
    var body: some View {
        Button(model.title) {
            model.onTap.send()
        }
        .foregroundStyle(model.style.foreground)
    }
}

#Preview {
    NoBackgroundButton(.init(title: "Forget password", style: .primary))
}
