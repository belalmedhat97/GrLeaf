//
//  PlantDetailsDTO.swift
//  GrLeaf
//
//  Created by belal medhat on 18/06/2026.
//

import Foundation

struct PlantDetailsDTO: Decodable, Sendable {
    let data: PlantDetailsDataDTO
    let meta: PlantDetailsMetaDTO
}

struct PlantDetailsMetaDTO: Decodable, Sendable {
    let lastModified: String?

    enum CodingKeys: String, CodingKey {
        case lastModified = "last_modified"
    }
}

struct PlantDetailsDataDTO: Decodable, Sendable {
    let id: Int
    let commonName: String?
    let slug: String
    let scientificName: String
    let mainSpeciesId: Int?
    let imageUrl: String?
    let year: Int?
    let bibliography: String?
    let author: String?
    let familyCommonName: String?
    let genusId: Int?
    let observations: String?
    let vegetable: Bool?
    let links: PlantDetailsLinksDTO
    let mainSpecies: PlantDetailsSpeciesDTO?
    let genus: PlantDetailsGenusDTO
    let family: PlantDetailsFamilyDTO
    let species: [PlantDetailsSpeciesSummaryDTO]
    let subspecies: [PlantDetailsSpeciesSummaryDTO]
    let varieties: [PlantDetailsSpeciesSummaryDTO]
    let hybrids: [PlantDetailsSpeciesSummaryDTO]
    let forms: [PlantDetailsSpeciesSummaryDTO]
    let subvarieties: [PlantDetailsSpeciesSummaryDTO]
    let sources: [PlantDetailsSourceDTO]

    enum CodingKeys: String, CodingKey {
        case id
        case commonName = "common_name"
        case slug
        case scientificName = "scientific_name"
        case mainSpeciesId = "main_species_id"
        case imageUrl = "image_url"
        case year
        case bibliography
        case author
        case familyCommonName = "family_common_name"
        case genusId = "genus_id"
        case observations
        case vegetable
        case links
        case mainSpecies = "main_species"
        case genus
        case family
        case species
        case subspecies
        case varieties
        case hybrids
        case forms
        case subvarieties
        case sources
    }
}

struct PlantDetailsLinksDTO: Decodable, Sendable {
    let selfLink: String?
    let species: String?
    let genus: String?
    let plant: String?
    let family: String?
    let plants: String?
    let divisionOrder: String?

    enum CodingKeys: String, CodingKey {
        case selfLink = "self"
        case species
        case genus
        case plant
        case family
        case plants
        case divisionOrder = "division_order"
    }
}

struct PlantDetailsSpeciesDTO: Decodable, Sendable {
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
    let vegetable: Bool?
    let imageUrl: String?
    let genus: String?
    let family: String?
    let duration: PlantDetailsDurationDTO?
    let ediblePart: [String]?
    let edible: Bool?
    let commonNames: [String: [String]]
    let distribution: PlantDetailsStringDistributionDTO
    let distributions: PlantDetailsCollectionDistributionDTO
    let flower: PlantDetailsFlowerDTO
    let foliage: PlantDetailsFoliageDTO
    let fruitOrSeed: PlantDetailsFruitOrSeedDTO
    let sources: [PlantDetailsSourceDTO]
    let specifications: PlantDetailsSpecificationsDTO
    let synonyms: [PlantDetailsSynonymDTO]
    let growth: PlantDetailsGrowthDTO
    let links: PlantDetailsLinksDTO

    enum CodingKeys: String, CodingKey {
        case id
        case commonName = "common_name"
        case slug
        case scientificName = "scientific_name"
        case year
        case bibliography
        case author
        case status
        case rank
        case familyCommonName = "family_common_name"
        case genusId = "genus_id"
        case observations
        case vegetable
        case imageUrl = "image_url"
        case genus
        case family
        case duration
        case ediblePart = "edible_part"
        case edible
        case commonNames = "common_names"
        case distribution
        case distributions
        case flower
        case foliage
        case fruitOrSeed = "fruit_or_seed"
        case sources
        case specifications
        case synonyms
        case growth
        case links
    }
}

struct PlantDetailsDurationDTO: Decodable, Sendable {
    let values: [String]

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()

        if let values = try? container.decode([String].self) {
            self.values = values
        } else {
            self.values = [try container.decode(String.self)]
        }
    }
}

struct PlantDetailsStringDistributionDTO: Decodable, Sendable {
    let native: [String]?
}
struct PlantDetailsCollectionDistributionDTO: Decodable, Sendable {
    let native: [PlantDetailsDistributionDTO]?
}

struct PlantDetailsDistributionDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let slug: String
    let tdwgCode: String?
    let tdwgLevel: Int?
    let speciesCount: Int?
    let links: PlantDetailsLinksDTO?

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case slug
        case tdwgCode = "tdwg_code"
        case tdwgLevel = "tdwg_level"
        case speciesCount = "species_count"
        case links
    }
}

struct PlantDetailsFlowerDTO: Decodable, Sendable {
    let color: [String]?
    let conspicuous: Bool?
}

struct PlantDetailsFoliageDTO: Decodable, Sendable {
    let texture: String?
    let color: [String]?
    let leafRetention: Bool?

    enum CodingKeys: String, CodingKey {
        case texture
        case color
        case leafRetention = "leaf_retention"
    }
}

struct PlantDetailsFruitOrSeedDTO: Decodable, Sendable {
    let conspicuous: Bool?
    let color: [String]?
    let shape: String?
    let seedPersistence: Bool?

    enum CodingKeys: String, CodingKey {
        case conspicuous
        case color
        case shape
        case seedPersistence = "seed_persistence"
    }
}

struct PlantDetailsSourceDTO: Decodable, Sendable {
    let lastUpdate: String?
    let id: String
    let name: String
    let url: String?
    let citation: String?

    enum CodingKeys: String, CodingKey {
        case lastUpdate = "last_update"
        case id
        case name
        case url
        case citation
    }
}

struct PlantDetailsSpecificationsDTO: Decodable, Sendable {
    let ligneousType: String?
    let growthForm: String?
    let growthHabit: String?
    let growthRate: String?
    let averageHeight: PlantDetailsCentimeterDTO
    let maximumHeight: PlantDetailsCentimeterDTO
    let nitrogenFixation: String?
    let shapeAndOrientation: String?
    let toxicity: String?

    enum CodingKeys: String, CodingKey {
        case ligneousType = "ligneous_type"
        case growthForm = "growth_form"
        case growthHabit = "growth_habit"
        case growthRate = "growth_rate"
        case averageHeight = "average_height"
        case maximumHeight = "maximum_height"
        case nitrogenFixation = "nitrogen_fixation"
        case shapeAndOrientation = "shape_and_orientation"
        case toxicity
    }
}

struct PlantDetailsCentimeterDTO: Decodable, Sendable {
    let cm: Double?
}

struct PlantDetailsMillimeterDTO: Decodable, Sendable {
    let mm: Double?
}

struct PlantDetailsTemperatureDTO: Decodable, Sendable {
    let degF: Double?
    let degC: Double?

    enum CodingKeys: String, CodingKey {
        case degF = "deg_f"
        case degC = "deg_c"
    }
}

struct PlantDetailsSynonymDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let author: String?
    let sources: [PlantDetailsSourceDTO]
}

struct PlantDetailsGrowthDTO: Decodable, Sendable {
    let description: String?
    let sowing: String?
    let daysToHarvest: Int?
    let rowSpacing: PlantDetailsCentimeterDTO
    let spread: PlantDetailsCentimeterDTO
    let phMaximum: Double?
    let phMinimum: Double?
    let light: Int?
    let atmosphericHumidity: Int?
    let growthMonths: [String]?
    let bloomMonths: [String]?
    let fruitMonths: [String]?
    let minimumPrecipitation: PlantDetailsMillimeterDTO
    let maximumPrecipitation: PlantDetailsMillimeterDTO
    let minimumRootDepth: PlantDetailsCentimeterDTO
    let minimumTemperature: PlantDetailsTemperatureDTO
    let maximumTemperature: PlantDetailsTemperatureDTO
    let soilNutriments: Int?
    let soilSalinity: Int?
    let soilTexture: Int?
    let soilHumidity: Int?

    enum CodingKeys: String, CodingKey {
        case description
        case sowing
        case daysToHarvest = "days_to_harvest"
        case rowSpacing = "row_spacing"
        case spread
        case phMaximum = "ph_maximum"
        case phMinimum = "ph_minimum"
        case light
        case atmosphericHumidity = "atmospheric_humidity"
        case growthMonths = "growth_months"
        case bloomMonths = "bloom_months"
        case fruitMonths = "fruit_months"
        case minimumPrecipitation = "minimum_precipitation"
        case maximumPrecipitation = "maximum_precipitation"
        case minimumRootDepth = "minimum_root_depth"
        case minimumTemperature = "minimum_temperature"
        case maximumTemperature = "maximum_temperature"
        case soilNutriments = "soil_nutriments"
        case soilSalinity = "soil_salinity"
        case soilTexture = "soil_texture"
        case soilHumidity = "soil_humidity"
    }
}

struct PlantDetailsGenusDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let slug: String
    let links: PlantDetailsLinksDTO
}

struct PlantDetailsFamilyDTO: Decodable, Sendable {
    let id: Int
    let name: String
    let commonName: String?
    let slug: String
    let links: PlantDetailsLinksDTO

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case commonName = "common_name"
        case slug
        case links
    }
}

struct PlantDetailsSpeciesSummaryDTO: Decodable, Sendable {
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
    let synonyms: [String]?
    let genus: String?
    let family: String?
    let links: PlantDetailsLinksDTO

    enum CodingKeys: String, CodingKey {
        case id
        case commonName = "common_name"
        case slug
        case scientificName = "scientific_name"
        case year
        case bibliography
        case author
        case status
        case rank
        case familyCommonName = "family_common_name"
        case genusId = "genus_id"
        case imageUrl = "image_url"
        case synonyms
        case genus
        case family
        case links
    }
}

extension PlantDetailsDTO {
    func toEntity() -> PlantDetailsEntity {
        PlantDetailsEntity(
            plant: data.toEntity(),
            lastModified: meta.lastModified
        )
    }
}

extension PlantDetailsDataDTO {
    func toEntity() -> PlantDetailsDataEntity {
        PlantDetailsDataEntity(
            id: id,
            commonName: commonName,
            slug: slug,
            scientificName: scientificName,
            mainSpeciesId: mainSpeciesId ?? 0,
            imageUrl: imageUrl,
            year: year,
            bibliography: bibliography,
            author: author,
            familyCommonName: familyCommonName,
            genusId: genusId,
            observations: observations,
            vegetable: vegetable ?? false,
            links: links.toEntity(),
            mainSpecies: mainSpecies?.toEntity(),
            genus: genus.toEntity(),
            family: family.toEntity(),
            species: species.map { $0.toEntity() },
            subspecies: subspecies.map { $0.toEntity() },
            varieties: varieties.map { $0.toEntity() },
            hybrids: hybrids.map { $0.toEntity() },
            forms: forms.map { $0.toEntity() },
            subvarieties: subvarieties.map { $0.toEntity() },
            sources: sources.map { $0.toEntity() }
        )
    }
}

extension PlantDetailsLinksDTO {
    func toEntity() -> PlantDetailsLinksEntity {
        PlantDetailsLinksEntity(
            selfURL: selfLink,
            speciesURL: species,
            genusURL: genus,
            plantURL: plant,
            familyURL: family,
            plantsURL: plants,
            divisionOrderURL: divisionOrder
        )
    }
}

extension PlantDetailsSpeciesDTO {
    func toEntity() -> PlantDetailsSpeciesEntity {
        PlantDetailsSpeciesEntity(
            id: id,
            commonName: commonName,
            slug: slug,
            scientificName: scientificName,
            year: year,
            bibliography: bibliography,
            author: author,
            status: status,
            rank: rank,
            familyCommonName: familyCommonName,
            genusId: genusId,
            observations: observations,
            vegetable: vegetable ?? false,
            imageUrl: imageUrl,
            genus: genus,
            family: family,
            duration: duration?.values,
            ediblePart: ediblePart,
            edible: edible ?? false,
            commonNames: commonNames,
            distribution: distribution.toEntity(),
            distributions: distributions.toEntity(),
            flower: flower.toEntity(),
            foliage: foliage.toEntity(),
            fruitOrSeed: fruitOrSeed.toEntity(),
            sources: sources.map { $0.toEntity() },
            specifications: specifications.toEntity(),
            synonyms: synonyms.map { $0.toEntity() },
            growth: growth.toEntity(),
            links: links.toEntity()
        )
    }
}

extension PlantDetailsStringDistributionDTO {
    func toEntity() -> PlantDetailsStringDistributionEntity {
        PlantDetailsStringDistributionEntity(native: native ?? ["No specific origin"])
    }
}
extension PlantDetailsCollectionDistributionDTO {
    func toEntity() -> PlantDetailsCollectionDistributionEntity {
        guard let distributions = native else { return PlantDetailsCollectionDistributionEntity.init(native: [.init(id: 0, name: "No specific origin", slug: "", tdwgCode: nil, tdwgLevel: nil, speciesCount: nil, links: nil)]) }
        return PlantDetailsCollectionDistributionEntity(native: distributions.map({ $0.toEntity() }))
    }
}
extension PlantDetailsDistributionDTO {
    func toEntity() -> PlantDetailsDistributionEntity {
        PlantDetailsDistributionEntity(
            id: id,
            name: name,
            slug: slug,
            tdwgCode: tdwgCode,
            tdwgLevel: tdwgLevel,
            speciesCount: speciesCount,
            links: links?.toEntity()
        )
    }
}

extension PlantDetailsFlowerDTO {
    func toEntity() -> PlantDetailsFlowerEntity {
        PlantDetailsFlowerEntity(color: color, conspicuous: conspicuous)
    }
}

extension PlantDetailsFoliageDTO {
    func toEntity() -> PlantDetailsFoliageEntity {
        PlantDetailsFoliageEntity(texture: texture, color: color, leafRetention: leafRetention)
    }
}

extension PlantDetailsFruitOrSeedDTO {
    func toEntity() -> PlantDetailsFruitOrSeedEntity {
        PlantDetailsFruitOrSeedEntity(
            conspicuous: conspicuous,
            color: color,
            shape: shape,
            seedPersistence: seedPersistence
        )
    }
}

extension PlantDetailsSourceDTO {
    func toEntity() -> PlantDetailsSourceEntity {
        PlantDetailsSourceEntity(
            lastUpdate: lastUpdate,
            id: id,
            name: name,
            url: url,
            citation: citation
        )
    }
}

extension PlantDetailsSpecificationsDTO {
    func toEntity() -> PlantDetailsSpecificationsEntity {
        PlantDetailsSpecificationsEntity(
            ligneousType: ligneousType,
            growthForm: growthForm,
            growthHabit: growthHabit,
            growthRate: growthRate,
            averageHeight: averageHeight.toEntity(),
            maximumHeight: maximumHeight.toEntity(),
            nitrogenFixation: nitrogenFixation,
            shapeAndOrientation: shapeAndOrientation,
            toxicity: toxicity
        )
    }
}

extension PlantDetailsCentimeterDTO {
    func toEntity() -> PlantDetailsCentimeterEntity {
        PlantDetailsCentimeterEntity(cm: cm)
    }
}

extension PlantDetailsMillimeterDTO {
    func toEntity() -> PlantDetailsMillimeterEntity {
        PlantDetailsMillimeterEntity(mm: mm)
    }
}

extension PlantDetailsTemperatureDTO {
    func toEntity() -> PlantDetailsTemperatureEntity {
        PlantDetailsTemperatureEntity(degF: degF, degC: degC)
    }
}

extension PlantDetailsSynonymDTO {
    func toEntity() -> PlantDetailsSynonymEntity {
        PlantDetailsSynonymEntity(
            id: id,
            name: name,
            author: author,
            sources: sources.map { $0.toEntity() }
        )
    }
}

extension PlantDetailsGrowthDTO {
    func toEntity() -> PlantDetailsGrowthEntity {
        PlantDetailsGrowthEntity(
            description: description,
            sowing: sowing,
            daysToHarvest: daysToHarvest,
            rowSpacing: rowSpacing.toEntity(),
            spread: spread.toEntity(),
            phMaximum: phMaximum,
            phMinimum: phMinimum,
            light: light,
            atmosphericHumidity: atmosphericHumidity,
            growthMonths: growthMonths,
            bloomMonths: bloomMonths,
            fruitMonths: fruitMonths,
            minimumPrecipitation: minimumPrecipitation.toEntity(),
            maximumPrecipitation: maximumPrecipitation.toEntity(),
            minimumRootDepth: minimumRootDepth.toEntity(),
            minimumTemperature: minimumTemperature.toEntity(),
            maximumTemperature: maximumTemperature.toEntity(),
            soilNutriments: soilNutriments,
            soilSalinity: soilSalinity,
            soilTexture: soilTexture,
            soilHumidity: soilHumidity
        )
    }
}

extension PlantDetailsGenusDTO {
    func toEntity() -> PlantDetailsGenusEntity {
        PlantDetailsGenusEntity(
            id: id,
            name: name,
            slug: slug,
            links: links.toEntity()
        )
    }
}

extension PlantDetailsFamilyDTO {
    func toEntity() -> PlantDetailsFamilyEntity {
        PlantDetailsFamilyEntity(
            id: id,
            name: name,
            commonName: commonName,
            slug: slug,
            links: links.toEntity()
        )
    }
}

extension PlantDetailsSpeciesSummaryDTO {
    func toEntity() -> PlantDetailsSpeciesSummaryEntity {
        PlantDetailsSpeciesSummaryEntity(
            id: id,
            commonName: commonName,
            slug: slug,
            scientificName: scientificName,
            year: year,
            bibliography: bibliography,
            author: author,
            status: status,
            rank: rank,
            familyCommonName: familyCommonName,
            genusId: genusId,
            imageUrl: imageUrl,
            synonyms: synonyms ?? [],
            genus: genus,
            family: family,
            links: links.toEntity()
        )
    }
}
