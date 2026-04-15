//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 13/01/2026.
//

import SwiftUI

public struct SegmentControl<SegmentType: SegmentItemProtocol & CaseIterable>: View {
    @Bindable private var model: SegmentControlModel<SegmentType>
    init(_ model: SegmentControlModel<SegmentType>) {
        self.model = model
    }
    public var body: some View {
        HStack() {
            ForEach(model.items) { item in
                Atoms.Segments.primary(.init(title: item.title,
                                  isSelected: item.id == model.selected))
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
                .onTapGesture {
                    withAnimation(.easeInOut) {
                        model.select(item)
                    }
                }
            }
        }.background(Tokens.Colors.Backgrounds.extraLightGreen)
            .clipShape(RoundedRectangle(cornerRadius: Tokens.Layout.radius(.twelve)))
    }
}


#Preview {
    let itemss: [RegisterSegmentTypes] = [.signIn, .signUp]
    let segmentModel : SegmentControlModel<RegisterSegmentTypes> = .init(items: itemss, selected: .signIn)
    SegmentControl(segmentModel)
}
