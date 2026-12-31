import Foundation
import Observation
import UIComponentsKit

@Observable
@MainActor
final class SeeAllViewModel<Item: Hashable> {
    typealias PresentFilters = ([String: String], @escaping ([String: String]) -> Void) -> Void

    let page: SeeAllPageModel<Item>
    private let source: any SeeAllDataSource<Item>
    private let mapper: SeeAllViewUIMapper
    private let field: SearchInputFieldModel
    private var query = SearchQuery()
    private var debounce = false
    private var hasNextPage = false
    private(set) var requestID = 0
    private(set) var isLoading = true
    private(set) var paginationFailed = false

    init(source: any SeeAllDataSource<Item>, type: SeeAllPageType, presentFilters: @escaping PresentFilters) {
        self.source = source
        let config = type.configuration
        mapper = SeeAllViewUIMapper(type: type)
        field = SearchInputFieldModel(placeholder: config.searchPlaceholder ?? "", text: "", style: .primary)
        page = SeeAllPageModel(header: mapper.getHeader(nil), searchField: field, listState: .loading,
                               showsSearch: config.searchPlaceholder != nil, showsFilters: config.supportsFilters)
        field.onTextChanged = { [weak self] in self?.search($0) }
        field.onFilterTap = { [weak self] in
            guard let self else { return }
            presentFilters(self.query.filterParams ?? [:]) { [weak self] in self?.applyFilters($0) }
        }
    }

    private var items: [Item] {
        if case .loaded(let list) = page.listState { return list.items }
        return []
    }

    func search(_ text: String) {
        let term = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let search = term.isEmpty ? nil : term
        guard query.search != search else { return }
        query.search = search
        reload(debounced: true)
    }

    func applyFilters(_ filters: [String: String]) {
        query.filterParams = filters
        field.isActiveFilter = !filters.isEmpty
        reload(debounced: false)
    }

    private func reload(debounced: Bool) {
        query.page = 1
        debounce = debounced
        hasNextPage = false
        page.header = mapper.getHeader(nil)
        page.listState = .loading
        schedule()
    }

    func loadMore(after item: Item) {
        guard !isLoading, !paginationFailed, hasNextPage, items.last == item else { return }
        query.page += 1
        schedule()
    }

    func retry() {
        guard !isLoading else { return }
        if query.page == 1 { page.listState = .loading }
        schedule()
    }

    private func schedule() {
        paginationFailed = false
        isLoading = true
        requestID += 1
    }

    func load() async {
        guard isLoading else { return }
        let id = requestID
        do {
            if debounce { try await Task.sleep(for: .milliseconds(500)) }
            guard id == requestID, !Task.isCancelled else { return }
            debounce = false
            let result = try await source.fetch(query: query)
            guard id == requestID, !Task.isCancelled else { return }
            let combined = items + result.items
            hasNextPage = result.hasNextPage && !result.items.isEmpty
            page.header = mapper.getHeader(result.total)
            if result.total == nil { page.header.plantsCounter = nil }
            if combined.isEmpty {
                page.listState = .empty(.init(title: String(localized: "No Results"),
                                               body: String(localized: "Try a different search or change your filters."),
                                               icon: .empty))
            } else {
                page.listState = .loaded(mapper.getList(from: combined))
            }
        } catch {
            guard id == requestID, !Task.isCancelled else { return }
            if items.isEmpty {
                page.header.plantsCounter = nil
                page.listState = .failed(.init(title: String(localized: "Couldn’t Load Results"),
                                                body: String(localized: "Please try again."),
                                                icon: .server))
            } else {
                paginationFailed = true
            }
        }
        isLoading = false
    }
}
