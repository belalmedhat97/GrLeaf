import SwiftUI
import UIComponentsKit

struct SeeAllView<Item: Hashable, Cell: View>: View {
    @State private var viewModel: SeeAllViewModel<Item>
    private let cell: (Item) -> Cell

    init(_ viewModel: SeeAllViewModel<Item>, @ViewBuilder cell: @escaping (Item) -> Cell) {
        _viewModel = State(initialValue: viewModel)
        self.cell = cell
    }

    var body: some View {
        PaginatedContent(viewModel: viewModel) {
            Pages.Screens.seeAll(viewModel.page) { item in
                cell(item).onAppear { viewModel.loadMore(after: item) }
            }
        }
    }
}

struct PaginatedContent<Item: Hashable, Content: View>: View {
    let viewModel: SeeAllViewModel<Item>
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack {
            content()
            if case .failed = viewModel.page.listState {
                Button("Try Again", action: viewModel.retry)
            } else if viewModel.paginationFailed {
                Button("Retry Loading More", action: viewModel.retry)
            }
        }
        .task(id: viewModel.requestID) {
            await viewModel.load()
        }
    }
}
