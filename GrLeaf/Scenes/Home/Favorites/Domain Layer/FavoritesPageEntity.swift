struct FavoritesPageEntity: Sendable {
    let favorites: [FavoriteEntity]
    let total: Int
    let hasMore: Bool
}
