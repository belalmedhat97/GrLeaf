//
//  FavoritesRepository.swift
//  GrLeaf
//
//  Created by belal medhat.
//

protocol FavoritesRepository {
    func getFavorites(page: Int, pageSize: Int) async throws -> FavoritesPageEntity
    func getFavorite(plantID: String) async throws -> FavoriteEntity?
    func createFavorite(_ favorite: CreateFavoriteEntity) async throws -> String
    func deleteFavorite(objectID: String) async throws
}
