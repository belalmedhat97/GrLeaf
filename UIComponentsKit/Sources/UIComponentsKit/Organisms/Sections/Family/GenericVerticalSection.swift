import SwiftUI

struct GenericVerticalSection<Item: Hashable, Content: View>: View {
    private let model: GenericVerticalSectionModel<Item>
    private let cell: (Item) -> Content
    private let onHeaderTap: () -> Void

    init(
        _ model: GenericVerticalSectionModel<Item>,
        @ViewBuilder cell: @escaping (Item) -> Content,
        onHeaderTap: @escaping () -> Void = {}
    ) {
        self.model = model
        self.cell = cell
        self.onHeaderTap = onHeaderTap
    }

    var body: some View {
        VStack(spacing: Tokens.Layout.padding(.sixteen)) {
            SectionHeader(model.header, onHeaderTap: onHeaderTap)
                .padding(.horizontal, Tokens.Layout.padding(.sixteen))

            VerticalGrid(
                items: model.items,
                columns: model.columns,
                spacing: model.spacing,
                cell: cell
            )
        }
    }
}
