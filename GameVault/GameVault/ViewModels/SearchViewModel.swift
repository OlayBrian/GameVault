//
//  SearchViewModels.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation
import Combine

@MainActor
class SearchViewModel: ObservableObject {
    @Published var games: [Game] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = RAWGService()

    func searchGames(query: String) async {
        guard !Task.isCancelled else { return }

        let query = query.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        errorMessage = nil
        games = []

        guard !query.isEmpty else {
            isLoading = false
            return
        }

        isLoading = true

        do {
            try await Task.sleep(for: .milliseconds(500))

            let results = try await service.searchGames(
                query: query
            )

            guard !Task.isCancelled else { return }

            games = results
            isLoading = false

        } catch {
            guard !Task.isCancelled else { return }

            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
}
