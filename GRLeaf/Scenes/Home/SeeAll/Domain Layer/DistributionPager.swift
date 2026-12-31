import Foundation

// A zone can finish before its neighbors, and a plant can occur in several zones.
@MainActor
final class DistributionPager {
    private let fetchZone: (String, SearchQuery) async throws -> PlantsFeedEntity
    private var nextPage = 1
    private var remaining: [String] = []
    private var seen: Set<Int> = []

    init(fetchZone: @escaping (String, SearchQuery) async throws -> PlantsFeedEntity) {
        self.fetchZone = fetchZone
    }

    func fetch(codes: [String], query: SearchQuery) async throws -> (plants: [PlantEntity], total: Int?, hasNext: Bool) {
        let zones = Set(codes).sorted()
        var active = query.page == 1 ? zones : remaining
        var ids = query.page == 1 ? Set<Int>() : seen
        var plants: [PlantEntity] = []
        var total: Int?
        var request = query
        if query.page > 1 {
            request.page = nextPage
        }

        // Skip fully overlapping pages so the grid receives a new last row.
        repeat {
            var next: [String] = []
            for code in active {
                try Task.checkCancellation()
                let result = try await fetchZone(code, request)
                plants.append(contentsOf: result.plants.filter { ids.insert($0.id).inserted })
                if zones.count == 1 { total = result.total }
                if result.pagination.next != nil { next.append(code) }
            }
            active = next
            request.page += 1
        } while plants.isEmpty && !active.isEmpty

        // Commit only complete batches, so a failed page can be retried.
        try Task.checkCancellation()
        remaining = active
        nextPage = request.page
        seen = ids
        return (plants, total ?? (active.isEmpty ? ids.count : nil), !active.isEmpty)
    }
}
