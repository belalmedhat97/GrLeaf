//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/09/2026.
//

import SwiftUI

struct SectionHeader: View {
    private let model: SectionHeaderModel
    var onHeaderTap: ()->() = {}
    init(_ model: SectionHeaderModel,
         onHeaderTap: @escaping ()->() = {}) {
        self.model = model
        self.onHeaderTap = onHeaderTap
    }
    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: Tokens.Layout.size(.eight)) {
                BasicLabel(.init(text: model.title,
                                 style: .primary))

                if let subtitle = model.subtitle {
                    BasicLabel(.init(text: subtitle,
                                     style: .hint))
                }
            }

            Spacer()

            if let buttonTitle = model.buttonTitle {
                BasicButton(.init(title: buttonTitle,
                                  style: .clear))
                {
                    onHeaderTap()
                }
                .frame(width: Tokens.Layout.size(.sixtyFour))
            }
        }
    }
}

#Preview {
    SectionHeader(
        .init(
            title: "Browse by Family",
            subtitle: "Explore botanical families",
            buttonTitle: "See All"
        )
    )
}
