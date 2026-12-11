//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/01/2026.
//

import SwiftUI

struct SegmentItem: View {
    private let model: SegmentItemModel
    init(_ model: SegmentItemModel) {
        self.model = model
    }
    
    var body: some View {
        Text(model.title)
            .font(model.isSelected ? SegmentItemStyle.active.font :  SegmentItemStyle.inactive.font)
            .foregroundColor(model.isSelected ? SegmentItemStyle.active.foreground : SegmentItemStyle.inactive.foreground)
            .frame(maxWidth: .infinity)
            .padding(.vertical, Tokens.Layout.size(.twelve))
            .background(model.isSelected ? SegmentItemStyle.active.background : SegmentItemStyle.inactive.background)
            .clipShape(RoundedRectangle(cornerRadius: Tokens.Layout.radius(.eight)))
            .padding(Tokens.Layout.radius(.four))
    }
}
#Preview {
    SegmentItem(.init(title: "sign in", isSelected: true))
        .background(Color.cyan)
}
