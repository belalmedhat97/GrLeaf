import SwiftUI
import UIComponentsKit

struct SeeAllView<Item: CollectionCardItem>: View {
    @State private var viewModel: SeeAllViewModel<Item>
    private let onSelect: (Item) -> Void

    init(_ viewModel: SeeAllViewModel<Item>, onSelect: @escaping (Item) -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onSelect = onSelect
    }

    var body: some View {
        PaginatedContent(viewModel: viewModel) {
            Pages.Screens.seeAll(
                viewModel.page,
                onSelect: onSelect,
                onLoadMore: viewModel.loadMore
            )
        }
    }
}

struct PaginatedContent<Item: Hashable, Content: View>: View {
    let viewModel: SeeAllViewModel<Item>
    @ViewBuilder let content: () -> Content

    var body: some View {
        Pages.Screens.paginated(
            state: viewModel.page.listState,
            paginationFailed: viewModel.paginationFailed,
            retry: viewModel.retry,
            content: content
        )
        .task(id: viewModel.requestID) {
            await viewModel.load()
        }
    }
}
