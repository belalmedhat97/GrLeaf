//
//  GenusSectionTemplate.swift
//  UIComponentsKit
//
//  Created by belal medhat on 04/09/2026.
//
import SwiftUI
struct GenusSectionTemplate: View {
    private let state: ViewState<GenericHorizontalSectionModel<GenusCardModel>>
    private let onSelect: (GenusCardModel) -> Void
    private let onSeeAll: () -> Void

    init(
        _ state: ViewState<GenericHorizontalSectionModel<GenusCardModel>>,
        onSelect: @escaping (GenusCardModel) -> Void = { _ in },
        onSeeAll: @escaping () -> Void = {}
    ) {
        self.state = state
        self.onSelect = onSelect
        self.onSeeAll = onSeeAll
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
                    .onTapGesture { onSelect(genus) }
            } onHeaderTap: {
                onSeeAll()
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
