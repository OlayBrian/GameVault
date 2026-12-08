//
//  SavedGameDetailsView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/8/26.
//

import SwiftUI

struct SavedGameDetailsView: View {
    let gameId: Int

    @StateObject private var viewModel = GameDetailsViewModel()

    var body: some View {
        Group {
            if let game = viewModel.game {
                GameDetailsView(
                    game: game,
                    detailsAlreadyLoaded: true
                )

            } else if let error = viewModel.errorMessage {
                VStack(spacing: 16) {
                    ContentUnavailableView(
                        "Unable to Load Game",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )

                    Button("Try Again") {
                        Task {
                            await viewModel.fetchDetails(id: gameId)
                        }
                    }
                }
                .navigationTitle("Game Details")

            } else {
                ProgressView("Loading game details...")
                    .frame(
                        maxWidth: .infinity,
                        maxHeight: .infinity
                    )
                    .navigationTitle("Game Details")
            }
        }
        .background(
            Color(red: 0.06, green: 0.08, blue: 0.12)
        )
        .navigationBarTitleDisplayMode(.inline)
        .task(id: gameId) {
            if viewModel.game == nil {
                await viewModel.fetchDetails(id: gameId)
            }
        }
    }
}
