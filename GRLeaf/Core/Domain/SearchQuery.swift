//
//  SearchQuery.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

struct SearchQuery {
    let id: String?
    var page: Int
    var search: String?
    var filterParams: [String: String]?

    init(
        id: String? = nil,
        page: Int = 1,
        search: String? = nil,
        filterParams: [String: String]? = nil
    ) {
        self.id = id
        self.page = page
        self.search = search
        self.filterParams = filterParams
    }
}
