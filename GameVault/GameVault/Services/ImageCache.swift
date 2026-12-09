//
//  ImageCache.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/8/26.
//

import UIKit

@MainActor
final class ImageCache {
    static let shared = ImageCache()

    private let cache = NSCache<NSURL, UIImage>()

    private init() {
        cache.countLimit = 100
        cache.totalCostLimit = 64 * 1024 * 1024
    }

    func get(for url: URL) -> UIImage? {
        cache.object(forKey: url as NSURL)
    }

    func set(_ image: UIImage, for url: URL) {
        let cost = image.cgImage.map {
            $0.bytesPerRow * $0.height
        } ?? 0

        cache.setObject(
            image,
            forKey: url as NSURL,
            cost: cost
        )
    }
}
