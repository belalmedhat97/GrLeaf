extension FavoriteDTO {
    func toEntity() -> FavoriteEntity {
        FavoriteEntity(
            objectID: objectID,
            family: family,
            genus: genus,
            year: year,
            rank: rank,
            plantID: plantID,
            imageURL: imageURL
        )
    }
}
