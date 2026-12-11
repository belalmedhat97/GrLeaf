//
//  SearchField.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/08/2026.
//


import SwiftUI

struct SearchField: View {
    @Bindable var model: SearchInputFieldModel
    init(_ model: SearchInputFieldModel) {
        self.model = model
    }

    var body: some View {
        HStack(spacing: Tokens.Layout.size(.twelve)) {

            Image(systemName: "magnifyingglass")
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(model.style.forground)

            TextField(
                model.placeholder,
                text: $model.text
            )
            .font(model.style.font)
            .foregroundStyle(model.style.forground)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()

            if !model.text.isEmpty {
                Button {
                    model.clear()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(model.style.forground)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, Tokens.Layout.size(.twenty))
        .frame(height: Tokens.Layout.size(.fortyEight))
        .frame(maxWidth: .infinity)
        .background {
            RoundedRectangle(
                cornerRadius: Tokens.Layout.radius(.sixteen)
            )
            .fill(.white)
        }
        .shadow(
            color: .black.opacity(0.06),
            radius: 12,
            x: 0,
            y: 5
        )
        .onChange(of: model.text) { _, newValue in
            model.onTextChanged(newValue)
        }
    }
}
#Preview {
    SearchField(.init(placeholder: "Search",
                      text: "",
                      style: .primary,
                      onFilterTap: {}))
}
