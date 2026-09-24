//
//  GenusSectionTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat on 04/09/2026.
//
import SwiftUI
struct GenusSectionTemplate: View {
    private let state: ViewState<GenericHorizontalSectionModel<GenusCardModel>>
    init(_ state: ViewState<GenericHorizontalSectionModel<GenusCardModel>>) {
        self.state = state
    }
    var body: some View {
        switch state {
        case .idle:
            EmptyView()
        case .loading:
            Skeleton(.horizontalSection(.genuies))
        case .loaded(let info):
            GenericHorizontalSection(info) { genus in
                GenusCard(genus)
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
    GenusSectionTemplate(.loading)
}
