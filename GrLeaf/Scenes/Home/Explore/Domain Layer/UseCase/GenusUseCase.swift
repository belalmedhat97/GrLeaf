//
//  GenusUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//


protocol GenusUseCase {
    func getGenuses(query: SearchQuery) async throws -> GenusEntity
}

class GenusUseCaseImpl: GenusUseCase {
    private let genusRepository: GenusRepository

    init(genusRepository: GenusRepository) {
        self.genusRepository = genusRepository
    }
    
    func getGenuses(query: SearchQuery) async throws -> GenusEntity {
        let genusDto = try await genusRepository.getGenus(query: query)
        return genusDto.toEntity()
    }
}
