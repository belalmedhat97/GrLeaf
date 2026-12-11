nonisolated struct CreateFavoriteResponseDTO: Decodable, Sendable {
    let objectID: String
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case objectID = "objectId"
        case createdAt
    }
}
