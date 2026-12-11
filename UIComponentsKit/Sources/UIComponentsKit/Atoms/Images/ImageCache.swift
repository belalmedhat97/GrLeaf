//
//  ImageCache.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/06/2026.
//

import UIKit
actor ImageCache {
    static let shared = ImageCache()
    private let cache = NSCache<NSURL, UIImage>()

    private init() {
        cache.countLimit = 100
        cache.totalCostLimit = 50 * 1024 * 1024 // 50MB
    }

    func load(for url: URL) -> UIImage? {
        cache.object(forKey: url as NSURL)
    }

    func save(_ image: UIImage, for url: URL) {
        cache.setObject(image, forKey: url as NSURL)
    }
}
