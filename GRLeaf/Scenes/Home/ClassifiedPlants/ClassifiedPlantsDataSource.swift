import Foundation
import UIComponentsKit

enum PlantClassification: Hashable {
    case family(FamilyCardModel)
    case genus(GenusCardModel)
    case continent(Continent)
    case distribution(title: String, codes: [String])

    var title: String {
        switch self {
        case .family(let family): family.name
        case .genus(let genus): genus.genusName
        case .continent(let continent): continent.rawValue
        case .distribution(let title, _): title
        }
    }

    var taxonomyHeader: FamilyHeaderModel? {
        switch self {
        case .family(let family):
            return .init(name: family.name, subtitle: String(localized: "\(family.slug) family"),
                         division: family.division)
        case .genus(let genus):
            let slug = genus.slug.isEmpty ? genus.genusName : genus.slug
            return .init(name: genus.genusName, subtitle: String(localized: "\(slug) genus"),
                         division: genus.familyName.isEmpty ? nil : genus.familyName)
        case .continent, .distribution:
            return nil
        }
    }

    var subtitle: String {
        switch self {
        case .family, .genus:
            return ""
        case .continent:
            return String(localized: "Continent")
        case .distribution:
            return String(localized: "Country")
        }
    }
}

struct ClassifiedPlantsDataSource: SeeAllDataSource {
    let scope: PlantClassification
    let useCase: SeeAllUseCase
    private let pager: DistributionPager

    init(scope: PlantClassification, useCase: SeeAllUseCase) {
        self.scope = scope
        self.useCase = useCase
        pager = DistributionPager(fetchZone: useCase.getPlantsByDistribution)
    }

    func fetch(query: SearchQuery) async throws -> SeeAllResult<PlantCardModel> {
        let result: PlantsFeedEntity
        switch scope {
        case .family(let family):
            var request = query
            var filters = query.filterParams ?? [:]
            filters["filter[family_name]"] = family.name
            request.filterParams = filters
            request.search = nil
            result = try await useCase.getPlants(query: request)
        case .genus(let genus):
            result = try await useCase.getPlantsByGenus(genus: genus.slug.isEmpty ? genus.genusName : genus.slug, query: query)
        case .continent(let continent):
            return try await distribution(continent.tdwgLevel1Codes.sorted(), query)
        case .distribution(_, let codes):
            return try await distribution(codes, query)
        }
        return .init(items: SeeAllViewUIMapper.mapPlantsToCard(result.plants),
                     total: result.total, hasNextPage: result.pagination.next != nil)
    }

    private func distribution(_ codes: [String], _ query: SearchQuery) async throws -> SeeAllResult<PlantCardModel> {
        let result = try await pager.fetch(codes: codes, query: query)
        return .init(items: SeeAllViewUIMapper.mapPlantsToCard(result.plants),
                     total: result.total, hasNextPage: result.hasNext)
    }
}
