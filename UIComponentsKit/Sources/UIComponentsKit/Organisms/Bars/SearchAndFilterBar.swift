//
//  SearchAndFilterBar.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/08/2026.
//


import SwiftUI

struct SearchBar: View {
    @Bindable var model: SearchInputFieldModel

    init(_ model: SearchInputFieldModel) {
        self.model = model
    }

    var body: some View {
        HStack(spacing: Tokens.Layout.size(.sixteen)) {
            SearchField(model)
            FilterButton(action: model.onFilterTap,
                         isActiveFilter: model.isActiveFilter)
        }
    }
}
#Preview {
    SearchBar(.init(placeholder: "Search",
                      text: "",
                    style: .primary,
                    onFilterTap: {}))
}
