//
//  SearchInputField.swift
//  UIComponentsKit
//
//  Created by belal medhat on 27/04/2026.
//

import SwiftUI
struct SearchInputField: View {
    @Bindable var model: SearchInputFieldModel
    init(_ model: SearchInputFieldModel) {
        self.model = model
    }
    var body: some View {
        HStack(spacing: Tokens.Layout.size(.sixteen)) {
            ZStack {
                RoundedRectangle(cornerRadius: Tokens.Layout.radius(.eight))
                    .fill(Tokens.Colors.Backgrounds.extraLightGreen)
                    .frame(height: Tokens.Layout.size(.fortyEight))
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(model.style.forground)
                    TextField(model.placeholder, text: $model.text)
                        .font(model.style.font)
                        .foregroundStyle(model.style.forground)
                    if !model.text.isEmpty {
                        Button {
                            model.clear()
                        } label: {
                            Image(systemName: "xmark")
                                .tint(model.style.forground)
                        }
                    }
                    Button {
                        model.onTextChanged(model.text)
                    } label: {
                        Image(Tokens.Icons.Objects.Generics.filter)
                            .frame(width: Tokens.Layout.size(.fortyEight),
                                   height: Tokens.Layout.size(.fortyEight),
                                   alignment: .trailing)
                            .foregroundStyle(model.style.forground)
                    }
                }.padding(Tokens.Layout.padding(.sixteen))
            }.shadow(color: .gray, radius: 0.8, x: 0.2, y: 1.5)
        }.onChange(of: model.text) { _, newValue in
            model.onTextChanged(newValue)
        }
    }
}

#Preview {
    SearchInputField(.init(placeholder: "Search plants", text: "", style: .primary))
}
