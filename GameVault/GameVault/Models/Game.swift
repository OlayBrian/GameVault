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
}
