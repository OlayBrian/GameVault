//
//  DiscoverView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct DiscoverView: View {
    @EnvironmentObject private var viewModel: DiscoverViewModel
    
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.games.isEmpty {
                    ProgressView("Loading games...")

                } else if let error = viewModel.errorMessage,
                          viewModel.games.isEmpty {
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

                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {

                            header

                            if let game = viewModel.featuredGame {
                                NavigationLink {
                                    GameDetailsView(game: game)
                                } label: {
                                    featuredGame(game)
                                }
                                .buttonStyle(.plain)
                            }

                            gameSection(
                                title: "Popular Games",
                                games: Array(
                                    viewModel.games.dropFirst()
                                )
                            )

                            gameSection(
                                title: "Recently Released",
                                games: viewModel.recentGames
                            )

                            if let error = viewModel.errorMessage {
                                Text(error)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)

                                Button("Try Again") {
                                    Task {
                                        await viewModel.fetchGames()
                                    }
                                }
                            }

                            Link(
                                "Game data provided by RAWG",
                                destination: URL(string: "https://rawg.io")!
                            )
                            .font(.caption)
                            .frame(maxWidth: .infinity)
                        }
                        .padding()
                    }
                    .refreshable {
                        await viewModel.fetchGames()
                    }
                }
            }
            .navigationTitle("GameVault")
            .navigationBarTitleDisplayMode(.inline)
            .background(
                Color(red: 0.06, green: 0.08, blue: 0.12)
            )
            .task {
                if viewModel.games.isEmpty && viewModel.errorMessage == nil {
                    await viewModel.fetchGames()
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("YOUR GAMING COMPANION")
                .font(.caption)
                .fontWeight(.semibold)
                .tracking(2)
                .foregroundStyle(.purple)

            Text("Discover")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Find your next favorite game.")
                .foregroundStyle(.secondary)
        }
    }

    private func featuredGame(_ game: Game) -> some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { geometry in
                CachedAsyncImage(
                    url: URL(string: game.backgroundImage ?? ""),
                    upgradeQuality: true
                ) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.2)
                }
                .frame(
                    width: geometry.size.width,
                    height: geometry.size.height
                )
                .clipped()
            }

            LinearGradient(
                colors: [.clear, .black.opacity(0.9)],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 8) {
                Text("FEATURED GAME")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .padding(6)
                    .background(.purple)
                    .clipShape(RoundedRectangle(cornerRadius: 5))

                Text(game.name)
                    .font(.title2)
                    .fontWeight(.bold)

                Label(
                    String(format: "%.1f / 5", game.rating),
                    systemImage: "star.fill"
                )
                .font(.subheadline)
                .foregroundStyle(.yellow)
            }
            .padding()
        }
        .frame(height: 210)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private func gameSection(
        title: String,
        games: [Game]
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)

            if games.isEmpty {
                Text("No games available.")
                    .foregroundStyle(.secondary)
            } else {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(games) { game in
                        NavigationLink {
                            GameDetailsView(game: game)
                        } label: {
                            GameCard(
                                game: game,
                                hideSensitiveImages: title == "Recently Released"
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

#Preview {
    DiscoverView()
        .environmentObject(DiscoverViewModel())

}
