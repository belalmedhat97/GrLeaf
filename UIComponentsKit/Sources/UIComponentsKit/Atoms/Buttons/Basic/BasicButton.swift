//
//  BasicButton.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI
import Combine

public struct BasicButton: View {
    private let model: BasicButtonModel
    private var onTap: () -> Void
    public init(_ model: BasicButtonModel,
                _ onTap: @escaping () -> Void) {
        self.model = model
        self.onTap = onTap
    }
    public var body: some View {
        Button {
            onTap()
        } label: {
            Text(model.title)
                .frame(maxWidth: .infinity, minHeight: 60)
                .foregroundStyle(model.style.foreground)
                .background(model.style.background)
                .clipShape(RoundedRectangle(cornerRadius: Tokens.Layout.Components.buttonCornerRadius))
                .font(model.style.font)
        }
    }
}

#Preview {
    var cancellables = Set<AnyCancellable>()
    let model: BasicButtonModel = .init(title: "Get Started", style: .primary)
    BasicButton(model) {
        print("got tapped")
    }
        .padding(.horizontal, 30)
}
