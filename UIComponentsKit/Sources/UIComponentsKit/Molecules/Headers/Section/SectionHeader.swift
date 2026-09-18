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
        HStack() {
            BasicLabel(.init(text: model.title,
                             style: .primary))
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
    SectionHeader(.init(title: "Family", buttonTitle: "See All"))
}
