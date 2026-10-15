import NetworkKit

protocol FavoritesDataProvider {
    func getFavorites(userID: String) async throws -> FavoritesDTO
    func createFavorite(_ favorite: CreateFavoriteDTO) async throws -> CreateFavoriteResponseDTO
}

struct FavoritesDataProviderImpl: FavoritesDataProvider {
    private let client: NetworkClient

    init(client: NetworkClient) {
        self.client = client
    }

    func getFavorites(userID: String) async throws -> FavoritesDTO {
        try await client.send(FavoritesRequest(userID: userID))
    }

    func createFavorite(_ favorite: CreateFavoriteDTO) async throws -> CreateFavoriteResponseDTO {
        try await client.send(CreateFavoriteRequest(favorite: favorite))
    }
}
