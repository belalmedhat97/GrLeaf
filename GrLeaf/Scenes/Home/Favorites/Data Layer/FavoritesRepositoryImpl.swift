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

    func getFavorites() async throws -> [FavoriteEntity] {
        let userID = try userIDRepository.readUserID()
        let response = try await provider.getFavorites(userID: userID)
        return response.results.map { $0.toEntity() }
    }

    func createFavorite(_ favorite: CreateFavoriteEntity) async throws {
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
        let _: CreateFavoriteResponseDTO = try await provider.createFavorite(dto)
    }
}
