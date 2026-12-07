//
//  GameResponse.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation

struct GameResponse: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [Game]
}
