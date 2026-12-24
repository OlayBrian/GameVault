//
//  FirestoreSavedGame.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/11/26.
//


import Foundation

struct FirestoreSavedGame: Codable, Identifiable {

    var id: String {
        String(gameId)
    }

    var gameId: Int
    var name: String
    var backgroundImage: String?
    var status: String
    var personalRating: Double?
    var review: String?
    var hoursPlayed: Double
    var dateAdded: Date

    init(game: Game) {
        self.gameId = game.id
        self.name = game.name
        self.backgroundImage = game.backgroundImage
        self.status = GameStatus.wishlist.rawValue
        self.personalRating = nil
        self.review = nil
        self.hoursPlayed = 0
        self.dateAdded = Date()
    }
}
