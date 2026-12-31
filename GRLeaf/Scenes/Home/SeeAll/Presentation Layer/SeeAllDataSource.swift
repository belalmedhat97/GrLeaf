import Foundation
import UIComponentsKit

struct SeeAllResult<Item: Hashable> {
    let items: [Item]
    let total: Int?
    let hasNextPage: Bool
}

@MainActor
protocol SeeAllDataSource<Item> {
    associatedtype Item: Hashable
    func fetch(query: SearchQuery) async throws -> SeeAllResult<Item>
}

struct PlantsDataSource: SeeAllDataSource {
    let useCase: SeeAllUseCase

    func fetch(query: SearchQuery) async throws -> SeeAllResult<PlantCardModel> {
        let result = try await useCase.getPlants(query: query)
        return .init(items: SeeAllViewUIMapper.mapPlantsToCard(result.plants),
                     total: result.total, hasNextPage: result.pagination.next != nil)
    }
}

struct FamiliesDataSource: SeeAllDataSource {
    let useCase: SeeAllUseCase

    func fetch(query: SearchQuery) async throws -> SeeAllResult<FamilyCardModel> {
        let result = try await useCase.getFamilies(query: query)
        let items = result.data.map {
            FamilyCardModel(id: $0.id, name: $0.name, commonName: $0.commonName,
                            slug: $0.slug, division: $0.divisionOrder?.name)
        }
        return .init(items: items, total: result.total, hasNextPage: result.pagination.next != nil)
    }
}

struct GeneraDataSource: SeeAllDataSource {
    let useCase: SeeAllUseCase

    func fetch(query: SearchQuery) async throws -> SeeAllResult<GenusCardModel> {
        var request = query
        if let name = query.search {
            var filters = query.filterParams ?? [:]
            filters["filter[name]"] = name
            request.filterParams = filters
        }
        let result = try await useCase.getGenuses(query: request)
        let items = result.data.map {
            GenusCardModel(id: $0.id, genusName: $0.name, familyName: $0.family?.name ?? "", slug: $0.slug)
        }
        return .init(items: items, total: result.total, hasNextPage: result.links.next != nil)
    }
}

struct ContinentsDataSource: SeeAllDataSource {
    func fetch(query: SearchQuery) async throws -> SeeAllResult<Continent> {
        let search = query.search ?? ""
        let items = Continent.allCases.filter { search.isEmpty || $0.rawValue.localizedCaseInsensitiveContains(search) }
        return .init(items: items, total: items.count, hasNextPage: false)
    }
}
