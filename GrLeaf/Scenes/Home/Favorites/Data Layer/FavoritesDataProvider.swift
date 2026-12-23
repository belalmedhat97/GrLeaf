//
//  FavoritesDataProvider.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import NetworkKit

protocol FavoritesDataProvider {
    func getFavorites(userID: String, page: Int, pageSize: Int) async throws -> FavoritesDTO
    func getFavorite(userID: String, plantID: String) async throws -> FavoritesDTO
    func createFavorite(_ favorite: CreateFavoriteDTO) async throws -> CreateFavoriteResponseDTO
    func deleteFavorite(objectID: String) async throws
}

struct FavoritesDataProviderImpl: FavoritesDataProvider {
    private let client: NetworkClient

    init(client: NetworkClient) {
        self.client = client
    }

    func getFavorites(userID: String, page: Int, pageSize: Int) async throws -> FavoritesDTO {
        try await client.send(
            FavoritesRequest(userID: userID, page: page, pageSize: pageSize)
        )
    }

    func getFavorite(userID: String, plantID: String) async throws -> FavoritesDTO {
        try await client.send(FavoriteStatusRequest(userID: userID, plantID: plantID))
    }

    func createFavorite(_ favorite: CreateFavoriteDTO) async throws -> CreateFavoriteResponseDTO {
        try await client.send(CreateFavoriteRequest(favorite: favorite))
    }

    func deleteFavorite(objectID: String) async throws {
        let _: EmptyResponse = try await client.send(DeleteFavoriteRequest(objectID: objectID))
    }
}
