//
//  FilterFooter.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/08/2026.
//

import SwiftUI

struct FilterFooter: View {
    private let model: FilterFooterModel
    init(_ model: FilterFooterModel) {
        self.model = model
    }

    var body: some View {
        HStack(spacing: 12) {
            BasicButton(model.resetBtn, model.onReset)
            BasicButton(model.applyBtn, model.onApply)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
    }
}
