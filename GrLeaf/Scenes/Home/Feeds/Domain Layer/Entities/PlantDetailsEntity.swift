//
//  PlantDetailsEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 18/06/2026.
//

import Foundation

struct PlantDetailsEntity: Sendable {
    let plant: PlantDetailsDataEntity
    let lastModified: String?
}

struct PlantDetailsDataEntity: Sendable {
    let id: Int
    let commonName: String?
    let slug: String
    let scientificName: String
    let mainSpeciesId: Int
    let imageUrl: String?
    let year: Int?
    let bibliography: String?
    let author: String?
    let familyCommonName: String?
    let genusId: Int?
    let observations: String?
    let vegetable: Bool
    let links: PlantDetailsLinksEntity
    let mainSpecies: PlantDetailsSpeciesEntity?
    let genus: PlantDetailsGenusEntity
    let family: PlantDetailsFamilyEntity
    let species: [PlantDetailsSpeciesSummaryEntity]
    let subspecies: [PlantDetailsSpeciesSummaryEntity]
    let varieties: [PlantDetailsSpeciesSummaryEntity]
    let hybrids: [PlantDetailsSpeciesSummaryEntity]
    let forms: [PlantDetailsSpeciesSummaryEntity]
    let subvarieties: [PlantDetailsSpeciesSummaryEntity]
    let sources: [PlantDetailsSourceEntity]
}

struct PlantDetailsLinksEntity: Sendable {
    let selfURL: String?
    let speciesURL: String?
    let genusURL: String?
    let plantURL: String?
    let familyURL: String?
    let plantsURL: String?
    let divisionOrderURL: String?
}

struct PlantDetailsSpeciesEntity: Sendable {
    let id: Int
    let commonName: String?
    let slug: String
    let scientificName: String
    let year: Int?
    let bibliography: String?
    let author: String?
    let status: String?
    let rank: String?
    let familyCommonName: String?
    let genusId: Int?
    let observations: String?
    let vegetable: Bool
    let imageUrl: String?
    let genus: String?
    let family: String?
    let duration: [String]?
    let ediblePart: [String]?
    let edible: Bool
    let commonNames: [String: [String]]
    let distribution: PlantDetailsStringDistributionEntity
    let distributions: PlantDetailsCollectionDistributionEntity
    let flower: PlantDetailsFlowerEntity
    let foliage: PlantDetailsFoliageEntity
    let fruitOrSeed: PlantDetailsFruitOrSeedEntity
    let sources: [PlantDetailsSourceEntity]
    let specifications: PlantDetailsSpecificationsEntity
    let synonyms: [PlantDetailsSynonymEntity]
    let growth: PlantDetailsGrowthEntity
    let links: PlantDetailsLinksEntity
}

struct PlantDetailsStringDistributionEntity: Sendable {
    let native: [String]
}
struct PlantDetailsCollectionDistributionEntity: Sendable {
    let native: [PlantDetailsDistributionEntity]
}

struct PlantDetailsDistributionEntity: Sendable {
    let id: Int
    let name: String
    let slug: String
    let tdwgCode: String?
    let tdwgLevel: Int?
    let speciesCount: Int?
    let links: PlantDetailsLinksEntity?
}

struct PlantDetailsFlowerEntity: Sendable {
    let color: [String]?
    let conspicuous: Bool?
}

struct PlantDetailsFoliageEntity: Sendable {
    let texture: String?
    let color: [String]?
    let leafRetention: Bool?
}

struct PlantDetailsFruitOrSeedEntity: Sendable {
    let conspicuous: Bool?
    let color: [String]?
    let shape: String?
    let seedPersistence: Bool?
}

struct PlantDetailsSourceEntity: Sendable {
    let lastUpdate: String?
    let id: String
    let name: String
    let url: String?
    let citation: String?
}

struct PlantDetailsSpecificationsEntity: Sendable {
    let ligneousType: String?
    let growthForm: String?
    let growthHabit: String?
    let growthRate: String?
    let averageHeight: PlantDetailsCentimeterEntity
    let maximumHeight: PlantDetailsCentimeterEntity
    let nitrogenFixation: String?
    let shapeAndOrientation: String?
    let toxicity: String?
}

struct PlantDetailsCentimeterEntity: Sendable {
    let cm: Double?
}

struct PlantDetailsMillimeterEntity: Sendable {
    let mm: Double?
}

struct PlantDetailsTemperatureEntity: Sendable {
    let degF: Double?
    let degC: Double?
}

struct PlantDetailsSynonymEntity: Sendable {
    let id: Int
    let name: String
    let author: String?
    let sources: [PlantDetailsSourceEntity]
}

struct PlantDetailsGrowthEntity: Sendable {
    let description: String?
    let sowing: String?
    let daysToHarvest: Int?
    let rowSpacing: PlantDetailsCentimeterEntity
    let spread: PlantDetailsCentimeterEntity
    let phMaximum: Double?
    let phMinimum: Double?
    let light: Int?
    let atmosphericHumidity: Int?
    let growthMonths: [String]?
    let bloomMonths: [String]?
    let fruitMonths: [String]?
    let minimumPrecipitation: PlantDetailsMillimeterEntity
    let maximumPrecipitation: PlantDetailsMillimeterEntity
    let minimumRootDepth: PlantDetailsCentimeterEntity
    let minimumTemperature: PlantDetailsTemperatureEntity
    let maximumTemperature: PlantDetailsTemperatureEntity
    let soilNutriments: Int?
    let soilSalinity: Int?
    let soilTexture: Int?
    let soilHumidity: Int?
}

struct PlantDetailsGenusEntity: Sendable {
    let id: Int
    let name: String
    let slug: String
    let links: PlantDetailsLinksEntity
}

struct PlantDetailsFamilyEntity: Sendable {
    let id: Int
    let name: String
    let commonName: String?
    let slug: String
    let links: PlantDetailsLinksEntity
}

struct PlantDetailsSpeciesSummaryEntity: Sendable {
    let id: Int
    let commonName: String?
    let slug: String
    let scientificName: String
    let year: Int?
    let bibliography: String?
    let author: String?
    let status: String?
    let rank: String?
    let familyCommonName: String?
    let genusId: Int?
    let imageUrl: String?
    let synonyms: [String]
    let genus: String?
    let family: String?
    let links: PlantDetailsLinksEntity
}
