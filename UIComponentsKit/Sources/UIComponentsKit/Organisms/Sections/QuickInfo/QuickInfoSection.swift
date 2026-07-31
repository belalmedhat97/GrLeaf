//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/07/2026.
//

import SwiftUI

struct QuickInfoSection: View {
    private let model: QuickInfoSectionModel
    init(_ model: QuickInfoSectionModel) {
        self.model = model
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitle(model.header)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(model.info) { item in
                        QuickInfoCard(.init(title: item.title,
                                                    value: item.value,
                                                    systemIcon: item.systemIcon))

                    }
                }
//                .padding(.horizontal, 20)
            }
//            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    let info: [QuickInfoModel] = [.init(title: "Family",
                      value: "Araceae", systemIcon: "arrow.triangle.branch"),
                .init(title: "Genus", value: "Monstera", systemIcon: "leaf"),
                .init(title: "Rank", value: "Species", systemIcon: "tag"),
                                  .init(title: "Status", value: "Accepted", systemIcon: "checkmark.circle"),
                                  .init(title: "Type", value: "Wild", systemIcon: "leaf.arrow.triangle.circlepath"),
                                  .init(title: "Year", value: "1849", systemIcon: "calendar")
    ]
    QuickInfoSection(.init(header: .init(title: "Quick Info", systemIcon: "square.grid.2x2"),
                           info: info))
}
