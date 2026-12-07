//
//  Platform.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation

struct Platform: Codable, Identifiable {
    let id: Int
    let name: String
}

struct GamePlatform: Codable {
    let platform: Platform
}
