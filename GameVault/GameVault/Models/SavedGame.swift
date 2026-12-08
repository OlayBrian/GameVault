//
//  SavedGame.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/8/26.
//

import Foundation
import SwiftData

@Model
final class SavedGame {

    @Attribute(.unique)
    var gameId: Int

    var id: UUID
    var name: String
    var backgroundImage: String?
    var status: String
    var personalRating: Double?
    var review: String?
    var hoursPlayed: Double
    var dateAdded: Date

    init(game: Game) {
        self.id = UUID()
        self.gameId = game.id
        self.name = game.name
        self.backgroundImage = game.backgroundImage
        self.status = "Wishlist"
        self.personalRating = nil
        self.review = nil
        self.hoursPlayed = 0
        self.dateAdded = Date()
    }
}
