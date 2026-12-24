//
//  GameStatus.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/8/26.
//

import SwiftUI

enum GameStatus: String, CaseIterable, Identifiable {
    case wishlist = "Wishlist"
    case backlog = "Backlog"
    case playing = "Playing"
    case completed = "Completed"
    case dropped = "Dropped"

    var id: String {
        rawValue
    }

    var icon: String {
        switch self {
        case .wishlist:
            return "heart"
        case .backlog:
            return "tray.full"
        case .playing:
            return "gamecontroller"
        case .completed:
            return "checkmark.circle"
        case .dropped:
            return "xmark.circle"
        }
    }

    var color: Color {
        switch self {
        case .wishlist:
            return .pink
        case .backlog:
            return .purple
        case .playing:
            return .blue
        case .completed:
            return .green
        case .dropped:
            return .red
        }
    }
}
