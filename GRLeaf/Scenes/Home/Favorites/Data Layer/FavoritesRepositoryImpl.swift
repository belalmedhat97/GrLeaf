//
//  FavoritesRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat.
//

struct FavoritesRepositoryImpl: FavoritesRepository {
    private let provider: FavoritesDataProvider
    private let userIDRepository: ReadUserIDRepository

    init(
        provider: FavoritesDataProvider,
        userIDRepository: ReadUserIDRepository
    ) {
        self.provider = provider
        self.userIDRepository = userIDRepository
    }

    func getFavorites(page: Int, pageSize: Int) async throws -> FavoritesPageEntity {
        let userID = try userIDRepository.readUserID()
        let response = try await provider.getFavorites(
            userID: userID,
            page: page,
            pageSize: pageSize
        )
        let favorites = response.results.map { $0.toEntity() }
        let total = response.count ?? favorites.count
        let hasMore = response.count.map { (page + 1) * pageSize < $0 }
            ?? (favorites.count == pageSize)
        return FavoritesPageEntity(
            favorites: favorites,
            total: total,
            hasMore: hasMore
        )
    }

    func getFavorite(plantID: String) async throws -> FavoriteEntity? {
        let userID = try userIDRepository.readUserID()
        let response = try await provider.getFavorite(userID: userID, plantID: plantID)
        return response.results.first?.toEntity()
    }

    func createFavorite(_ favorite: CreateFavoriteEntity) async throws -> String {
        let userID = try userIDRepository.readUserID()
        let dto = CreateFavoriteDTO(
            family: favorite.family,
            genus: favorite.genus,
            year: favorite.year,
            rank: favorite.rank,
            plantID: favorite.plantID,
            imageURL: favorite.imageURL,
            userID: CreateFavoriteUserPointerDTO(objectID: userID)
        )
        let response = try await provider.createFavorite(dto)
        return response.objectID
    }

    func deleteFavorite(objectID: String) async throws {
        try await provider.deleteFavorite(objectID: objectID)
    }
}
