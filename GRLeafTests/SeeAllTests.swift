import Foundation
import Testing
import UIComponentsKit
@testable import GRLeaf

@MainActor
struct SeeAllTests {
    private final class Source: SeeAllDataSource {
        var requests: [SearchQuery] = []
        var fail = false
        var onFetch: (() -> Void)?

        func fetch(query: SearchQuery) async throws -> SeeAllResult<Int> {
            requests.append(query)
            onFetch?()
            if fail { throw URLError(.timedOut) }
            return .init(items: [query.page], total: 2, hasNextPage: query.page < 2)
        }
    }

    private func model(_ source: Source) -> SeeAllViewModel<Int> {
        SeeAllViewModel(source: source, type: .plants) { _, _ in }
    }

    @Test func paginationAndReset() async {
        let source = Source()
        let viewModel = model(source)
        await viewModel.load()
        viewModel.loadMore(after: 1)
        viewModel.loadMore(after: 1)
        await viewModel.load()
        viewModel.loadMore(after: 2)
        #expect(!viewModel.isLoading)
        viewModel.search("rose")
        await viewModel.load()
        viewModel.loadMore(after: 1)
        await viewModel.load()
        viewModel.applyFilters(["filter[year]": "1900"])
        await viewModel.load()
        #expect(source.requests.map(\.page) == [1, 2, 1, 2, 1])
        #expect(source.requests.last?.search == "rose")
        #expect(source.requests.last?.filterParams == ["filter[year]": "1900"])
    }

    @Test func ignoresSupersededResponse() async {
        let source = Source()
        let viewModel = model(source)
        source.onFetch = { [weak viewModel] in viewModel?.applyFilters([:]) }
        await viewModel.load()
        guard case .loading = viewModel.page.listState else {
            Issue.record("An obsolete response replaced the new request")
            return
        }
        source.onFetch = nil
        await viewModel.load()
        #expect(!viewModel.isLoading)
    }

    @Test func retryPreservesPageAndRows() async {
        let source = Source()
        let viewModel = model(source)
        source.fail = true
        await viewModel.load()
        guard case .failed = viewModel.page.listState else {
            Issue.record("Expected an initial error")
            return
        }
        source.fail = false
        viewModel.retry()
        await viewModel.load()
        source.fail = true
        viewModel.loadMore(after: 1)
        await viewModel.load()
        #expect(viewModel.paginationFailed)
        source.fail = false
        viewModel.retry()
        await viewModel.load()
        #expect(source.requests.map(\.page) == [1, 1, 2, 2])
        guard case .loaded(let list) = viewModel.page.listState else {
            Issue.record("Expected the retried page")
            return
        }
        #expect(list.items == [1, 2])
    }

    @Test func genusScopeSurvivesFilterReset() {
        var query = SearchQuery(page: 2, filterParams: ["filter[year]": "1900"])
        let request = PlantsByGenusRequest(query: query, genus: "Rosa")
        #expect(request.path == "/genus/rosa/plants")
        #expect(request.queryItems.contains(URLQueryItem(name: "filter[year]", value: "1900")))
        query.filterParams = [:]
        let reset = PlantsByGenusRequest(query: query, genus: "Rosa")
        #expect(reset.path == request.path)
        #expect(reset.queryItems == [URLQueryItem(name: "page", value: "2")])
        #expect(PlantSearchRequest(query: .init(search: "rose")).path == "/plants/search")
    }

    @Test func localContinents() async throws {
        let source = ContinentsDataSource()
        let continent = try #require(Continent.allCases.first)
        let result = try await source.fetch(query: .init(search: continent.rawValue.lowercased()))
        #expect(result.items.contains(continent))
        #expect(!result.hasNextPage)
        let empty = try await source.fetch(query: .init(search: "no-such-continent"))
        #expect(empty.items.isEmpty)
    }

    @Test func distributionSkipsExhaustedZonesAndDuplicatePages() async throws {
        var calls: [String] = []
        let pager = DistributionPager { zone, query in
            calls.append("\(zone)-\(query.page)")
            let id = query.page == 3 ? 2 : 1
            let plant = PlantEntity(
                id: id, author: nil, bibliography: nil, commonName: nil, family: nil,
                familyCommonName: nil, genus: nil, genusId: nil, plantId: nil, rank: nil,
                scientificName: nil, slug: nil, status: nil, synonyms: [], year: nil,
                links: .init(genusURL: "", plantURL: "", selfURL: ""), imageUrl: ""
            )
            let next = zone == "A" && query.page < 3 ? "next" : nil
            return .init(plants: [plant], pagination: .init(first: nil, last: nil, next: next, current: nil), total: 3)
        }
        let codes = ["B", "A", "A"]
        let first = try await pager.fetch(codes: codes, query: .init())
        #expect(first.plants.map(\.id) == [1])
        #expect(first.total == nil)
        let second = try await pager.fetch(codes: codes, query: .init(page: 2))
        #expect(second.plants.map(\.id) == [2])
        #expect(second.total == 2)
        #expect(!second.hasNext)
        #expect(calls == ["A-1", "B-1", "A-2", "A-3"])
        let reset = try await pager.fetch(codes: codes, query: .init())
        #expect(reset.plants.map(\.id) == [1])
    }

    private final class ClassificationSpy: SeeAllUseCase {
        var requests: [SearchQuery] = []
        var genus: String?

        func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity {
            requests.append(query)
            return .init(plants: [], pagination: .init(first: nil, last: nil, next: nil, current: nil), total: 0)
        }

        func getPlantsByGenus(genus: String, query: SearchQuery) async throws -> PlantsFeedEntity {
            self.genus = genus
            return try await getPlants(query: query)
        }

        func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity { throw URLError(.badURL) }
        func getGenuses(query: SearchQuery) async throws -> GenusEntity { throw URLError(.badURL) }
        func getPlantsByDistribution(zone: String, query: SearchQuery) async throws -> PlantsFeedEntity {
            throw URLError(.badURL)
        }
    }

    @Test func familySelectionSurvivesFilteringAndPagination() async throws {
        let spy = ClassificationSpy()
        let family = FamilyCardModel(id: 1, name: "Acanthaceae", commonName: nil, slug: "acanthaceae", division: "Lamiales")
        let source = ClassifiedPlantsDataSource(scope: .family(family), useCase: spy)
        _ = try await source.fetch(query: .init(page: 2, filterParams: ["filter[year]": "1900"]))
        _ = try await source.fetch(query: .init())
        #expect(spy.requests.map(\.page) == [2, 1])
        #expect(spy.requests.first?.filterParams?["filter[year]"] == "1900")
        #expect(spy.requests.last?.filterParams == ["filter[family_name]": "Acanthaceae"])
        #expect(spy.requests.allSatisfy { $0.filterParams?["filter[family_name]"] == family.name })
    }

    @Test func genusSelectionUsesDisplayNameAndRequestsSlug() async throws {
        let spy = ClassificationSpy()
        let genus = GenusCardModel(genusName: "Abacopteris", familyName: "Aspleniaceae", slug: "abacopteris")
        let source = ClassifiedPlantsDataSource(scope: .genus(genus), useCase: spy)
        _ = try await source.fetch(query: .init(filterParams: ["filter[year]": "1900"]))
        #expect(source.scope.title == "Abacopteris")
        #expect(spy.genus == "abacopteris")
        #expect(spy.requests.first?.filterParams?["filter[year]"] == "1900")
    }
}
