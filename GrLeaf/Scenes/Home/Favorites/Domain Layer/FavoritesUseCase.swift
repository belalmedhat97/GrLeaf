//
//  FavoritesUseCase.swift
//  GrLeaf
//
//  Created by belal medhat.
//

protocol FavoritesUseCase {
    func getFavorites(page: Int, pageSize: Int) async throws -> FavoritesPageEntity
    func getFavorite(plantID: String) async throws -> FavoriteEntity?
    func createFavorite(_ favorite: CreateFavoriteEntity) async throws -> String
    func deleteFavorite(objectID: String) async throws
}

struct FavoritesUseCaseImpl: FavoritesUseCase {
    private let repository: FavoritesRepository

    init(repository: FavoritesRepository) {
        self.repository = repository
    }

    func getFavorites(page: Int, pageSize: Int) async throws -> FavoritesPageEntity {
        try await repository.getFavorites(page: page, pageSize: pageSize)
    }

    func getFavorite(plantID: String) async throws -> FavoriteEntity? {
        try await repository.getFavorite(plantID: plantID)
    }

    func createFavorite(_ favorite: CreateFavoriteEntity) async throws -> String {
        try await repository.createFavorite(favorite)
    }

    func deleteFavorite(objectID: String) async throws {
        try await repository.deleteFavorite(objectID: objectID)
    }
}
