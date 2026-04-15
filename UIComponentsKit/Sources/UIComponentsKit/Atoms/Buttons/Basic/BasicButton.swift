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
    public init(_ model: BasicButtonModel) {
        self.model = model
    }
    public var body: some View {
        Button {
            model.onTap.send()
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
    BasicButton(model)
        .padding(.horizontal, 30)
        .onAppear {
            model.onTap
                .sink { _ in
                    print("got tapped")
                }
                .store(in: &cancellables)
        }
    
}
