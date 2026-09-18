//
//  CustomChipFlow.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/07/2026.
//

import SwiftUI
public struct chipModel: Identifiable {
    public var id: UUID = UUID()
    var icon: String
    var text: String
    public init(icon: String, text: String) {
        self.icon = icon
        self.text = text
    }
}
struct CustomChipFlow: View {
    let chips: [chipModel]
    
    var body: some View {
        if !chips.isEmpty {
            ScrollView(.horizontal, showsIndicators: false) {
                HorizontalFlowLayout(spacing: 8, maxRows: 3) {
                    ForEach(chips) { chip in
                        DefaultChip(.init(icon: chip.icon, text: chip.text))
                    }
                }
                .padding(.vertical, 4) // Prevents edge clipping
                .padding(.horizontal)
            }
        }
    }
}
#Preview {
    let locationsTitle: [chipModel] = [.init(icon: "🇪🇬", text: "egypt"),
                                       .init(icon: "🇲🇽", text: "Mexico"),
                                       .init(icon: "🇲🇽", text: "Guatemala"),
                                       .init(icon: "🇲🇽", text: "Honduras"),
                                       .init(icon: "🇲🇽", text: "Costa Rica"),
                                       .init(icon: "🇲🇽", text: "Panama"),
                                       .init(icon: "🇲🇽", text: "Colombia"),
                                       .init(icon: "🇲🇽", text: "Central America"),
                                       .init(icon: "🇲🇽", text: "Honduras"),
                                       .init(icon: "🇲🇽", text: "Costa Rica"),
                                       .init(icon: "🇲🇽", text: "Panama"),
                                       .init(icon: "🇲🇽", text: "Colombia"),
                                       .init(icon: "🇲🇽", text: "Central America"),
                                       .init(icon: "🇲🇽", text: "Honduras"),
                                       .init(icon: "🇲🇽", text: "Costa Rica"),
                                       .init(icon: "🇲🇽", text: "Panama"),
                                       .init(icon: "🇲🇽", text: "Colombia"),
                                       .init(icon: "🇲🇽", text: "Central America")]
    CustomChipFlow(chips: locationsTitle)
}
struct HorizontalFlowLayout: Layout {
    var spacing: CGFloat = 8
    var maxRows: Int = 3

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        
        // If there are no rows (e.g., 0 chips), return 0 size
        guard !rows.isEmpty else { return .zero }
        
        // 1. Total height = sum of actual row heights + spacing between actual rows
        let rowsHeight = rows.reduce(0) { $0 + $1.height }
        let totalSpacing = CGFloat(rows.count - 1) * spacing
        let totalHeight = rowsHeight + totalSpacing
        
        // 2. Total width = the width of the longest row
        let totalWidth = rows.map { $0.width }.max() ?? 0
        
        return CGSize(width: totalWidth, height: totalHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        var currentY = bounds.minY

        for row in rows {
            var currentX = bounds.minX
            for index in row.indices {
                let view = subviews[index]
                let size = view.sizeThatFits(.unspecified)
                
                // Position each view in the row
                view.place(at: CGPoint(x: currentX, y: currentY), proposal: .unspecified)
                currentX += size.width + spacing
            }
            // Move Y down by the current row's exact height
            currentY += row.height + spacing
        }
    }

    private struct Row {
        var indices: [Int] = []
        var width: CGFloat = 0
        var height: CGFloat = 0
    }

    private func computeRows(proposal: ProposedViewSize, subviews: Subviews) -> [Row] {
        guard !subviews.isEmpty else { return [] }
        
        // Only create as many rows as we have chips (up to maxRows)
        let actualRowCount = min(subviews.count, maxRows)
        var rows: [Row] = Array(repeating: Row(), count: actualRowCount)
        var rowIndex = 0

        for (index, subview) in subviews.enumerated() {
            let size = subview.sizeThatFits(.unspecified)
            
            rows[rowIndex].indices.append(index)
            rows[rowIndex].width += size.width + spacing
            rows[rowIndex].height = max(rows[rowIndex].height, size.height)

            // Cycle through available active rows
            rowIndex = (rowIndex + 1) % actualRowCount
        }
        return rows
    }
}

