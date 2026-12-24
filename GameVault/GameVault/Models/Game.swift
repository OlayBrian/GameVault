//
//  Game.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation

struct Game: Codable, Identifiable {
    let id: Int
    let name: String
    let descriptionRaw: String?
    let backgroundImage: String?
    let released: String?
    let rating: Double
    let genres: [Genre]?
    let platforms: [GamePlatform]?
    let metacritic: Int?
    let tags: [Tag]?
    let esrbRating: ESRBRating?

    var hasSensitiveContent: Bool {
        let sensitiveTags: Set<String> = [
            "nsfw",
            "adult-only",
            "adults-only",
            "hentai",
            "erotic",
            "pornography",
            "explicit-sexual-content"
        ]

        let hasSensitiveTag = tags?.contains {
            sensitiveTags.contains($0.slug.lowercased())
        } ?? false

        let isAdultsOnly =
            esrbRating?.slug.lowercased() == "adults-only"

        return hasSensitiveTag || isAdultsOnly
    }
}

struct ESRBRating: Codable {
    let id: Int
    let name: String
    let slug: String
}
