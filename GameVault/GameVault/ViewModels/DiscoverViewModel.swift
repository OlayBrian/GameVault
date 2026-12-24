//
//  DiscoverViewModel.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation
import Combine

@MainActor
class DiscoverViewModel: ObservableObject {
    @Published var games: [Game] = []
    @Published var recentGames: [Game] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = RAWGService()

    var featuredGame: Game? {
        games.first
    }

    func fetchGames() async {
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            games = try await service.fetchGames()
            recentGames = try await service.fetchRecentlyReleasedGames()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
