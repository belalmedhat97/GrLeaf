protocol FavoritesRepository {
    func getFavorites() async throws -> [FavoriteEntity]
    func createFavorite(_ favorite: CreateFavoriteEntity) async throws
}
