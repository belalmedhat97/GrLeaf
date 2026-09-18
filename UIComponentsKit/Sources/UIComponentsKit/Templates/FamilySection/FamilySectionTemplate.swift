//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 03/09/2026.
//

import SwiftUI

struct FamilySectionTemplate: View {
    private let state: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>
    init(_ state: ViewState<GenericHorizontalSectionModel<FamilyCardModel>>) {
        self.state = state
    }
    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.horizontalSection(.families))
        case .loaded(let info):
            GenericHorizontalSection(info) { family in
                FamilyCard(family)
            } onHeaderTap: {
                print("")
            }
        case .failed(let error):
            ViewStateCard(error)
        case .empty(let state):
            ViewStateCard(state)
        }
    }
}

#Preview {

    FamilySectionTemplate(.loading)
}
