//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 16/06/2026.
//

import SwiftUI

// 3. Taxonomy Meta Info Molecule
struct InformaticHeader: View {
    private let model: InformaticHeaderModel
    init(_ model: InformaticHeaderModel) {
        self.model = model
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(model.label.uppercased())
                .font(.setCustom(.InterRegular,
                                 size: Tokens.Layout.size(.twelve)))
                .foregroundColor(.gray.opacity(0.8))
                .tracking(0.5)
            Text(model.value)
                .font(.setCustom(.InterBold,
                                 size: Tokens.Layout.size(.sixteen)))
        }
    }
}

#Preview {
    InformaticHeader(.init(label: "Family", value: "Araceae"))
}
