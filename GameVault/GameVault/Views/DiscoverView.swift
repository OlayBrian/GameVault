//
//  DiscoverView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct DiscoverView: View {
    @StateObject private var viewModel = DiscoverViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading games...")

                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 16) {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.largeTitle)

                        Text(error)
                            .multilineTextAlignment(.center)

                        Button("Try Again") {
                            Task {
                                await viewModel.fetchGames()
                            }
                        }
                    }
                    .padding()

                } else if viewModel.games.isEmpty {
                    ContentUnavailableView(
                        "No Games Found",
                        systemImage: "gamecontroller"
                    )

                } else {
                    List(viewModel.games) { game in
                        VStack(alignment: .leading, spacing: 5) {
                            Text(game.name)
                                .font(.headline)

                            Text("Rating: \(game.rating, specifier: "%.1f")")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .refreshable {
                        await viewModel.fetchGames()
                    }
                }
            }
            .navigationTitle("Discover")
            .task {
                await viewModel.fetchGames()
            }
        }
    }
}

#Preview {
    DiscoverView()
}
