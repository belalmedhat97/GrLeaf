//
//  ContinentDetailsHeader.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct ContinentDetailsHeader: View {
    private let model: ContinentDetailsHeaderModel

    init(_ model: ContinentDetailsHeaderModel) {
        self.model = model
    }

    var body: some View {
        HStack(alignment: .center, spacing: Tokens.Layout.size(.sixteen)) {
            VStack(alignment: .leading, spacing: Tokens.Layout.size(.four)) {
                Text(model.eyebrow)
                    .font(.caption.weight(.semibold))
                    .tracking(2)
                    .foregroundStyle(Tokens.Colors.Backgrounds.darkGreen)
                Text(model.title)
                    .font(.largeTitle.bold())
                Text(model.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            ContinentIcon(model.continent, size: 128)
                .foregroundStyle(Tokens.Colors.Backgrounds.darkGreen.opacity(0.72))
                .contentTransition(.symbolEffect(.replace))
                .accessibilityLabel(model.continent.title)
                .frame(minWidth: 128)
        }
        .animation(.smooth, value: model.continent)
    }
}
