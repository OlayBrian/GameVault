//
//  GameVaultApp.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/3/26.
//

import SwiftUI
import SwiftData

@main
struct GameVaultApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: SavedGame.self)
    }
}
