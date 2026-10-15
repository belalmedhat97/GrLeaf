protocol FavoritesUseCase {
    func getFavorites() async throws -> [FavoriteEntity]
    func createFavorite(_ favorite: CreateFavoriteEntity) async throws
}

struct FavoritesUseCaseImpl: FavoritesUseCase {
    private let repository: FavoritesRepository

    init(repository: FavoritesRepository) {
        self.repository = repository
    }

    func getFavorites() async throws -> [FavoriteEntity] {
        try await repository.getFavorites()
    }

    func createFavorite(_ favorite: CreateFavoriteEntity) async throws {
        try await repository.createFavorite(favorite)
    }
}
