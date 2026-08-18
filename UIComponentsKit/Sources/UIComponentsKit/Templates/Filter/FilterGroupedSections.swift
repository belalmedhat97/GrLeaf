//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/08/2026.
//

import SwiftUI
struct FilterGroupedSections: View {
    @Binding var sections: [FilterSectionInfo]

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                ForEach($sections) { $section in
                    FilterSection(section: $section)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
        }
    }
}
