//
//  GameDetailsViewModel.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation
import Combine

@MainActor
class GameDetailsViewModel: ObservableObject {
    @Published var game: Game?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = RAWGService()

    func fetchDetails(id: Int) async {
        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            game = try await service.fetchGameDetails(id: id)
        } catch {
            if !Task.isCancelled {
                errorMessage = error.localizedDescription
            }
        }
    }
}
