//
//  GameDetailsView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct GameDetailsView: View {
    let game: Game

    @StateObject private var viewModel = GameDetailsViewModel()

    private var displayedGame: Game {
        viewModel.game ?? game
    }
    
    private var formattedDescription: String {
        guard let description = displayedGame.descriptionRaw,
              !description.isEmpty else {
            return "No description available."
        }

        return description
            .replacingOccurrences(
                of: "\r\n",
                with: "\n"
            )
            .replacingOccurrences(
                of: "\\n[\\t ]*\\n|\\n",
                with: "\n\n",
                options: .regularExpression
            )
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                coverImage

                Text(displayedGame.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                ratingSection

                if let released = displayedGame.released {
                    Label(released, systemImage: "calendar")
                        .foregroundStyle(.secondary)
                }

                Divider()

                Text("About the Game")
                    .font(.title2)
                    .fontWeight(.bold)

                if viewModel.isLoading ||
                    (viewModel.game == nil && viewModel.errorMessage == nil) {

                    ProgressView("Loading description...")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)

                } else if let error = viewModel.errorMessage {

                    Text(error)
                        .foregroundStyle(.secondary)

                    Button("Try Again") {
                        Task {
                            await viewModel.fetchDetails(id: game.id)
                        }
                    }

                } else {

                    Text(formattedDescription)
                        .foregroundStyle(.secondary)
                        .lineSpacing(5)

                    if let description = displayedGame.descriptionRaw,
                       !description.isEmpty {
                        GameSummaryView(game: displayedGame)
                    }
                }

                Divider()

                Text("Genres")
                    .font(.title2)
                    .fontWeight(.bold)

                tagSection(
                    displayedGame.genres?.map { $0.name } ?? []
                )

                Divider()

                Text("Platforms")
                    .font(.title2)
                    .fontWeight(.bold)

                tagSection(
                    displayedGame.platforms?.map {
                        $0.platform.name
                    } ?? []
                )

                Link(
                    "Game data provided by RAWG",
                    destination: URL(string: "https://rawg.io")!
                )
                .font(.caption)
                .frame(maxWidth: .infinity)
            }
            .padding()
        }
        .background(
            Color(red: 0.06, green: 0.08, blue: 0.12)
        )
        .navigationTitle("Game Details")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.fetchDetails(id: game.id)
        }
    }

    private var coverImage: some View {
        GeometryReader { geometry in
            AsyncImage(
                url: URL(
                    string: displayedGame.backgroundImage ?? ""
                )
            ) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ZStack {
                    Color.gray.opacity(0.2)

                    Image(systemName: "gamecontroller")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(
                width: geometry.size.width,
                height: geometry.size.height
            )
            .clipped()
        }
        .frame(height: 230)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var ratingSection: some View {
        HStack(spacing: 16) {
            Label(
                String(
                    format: "%.1f / 5",
                    displayedGame.rating
                ),
                systemImage: "star.fill"
            )
            .foregroundStyle(.yellow)

            if let score = displayedGame.metacritic {
                Text("Metacritic: \(score)")
                    .fontWeight(.semibold)
                    .foregroundStyle(.green)
            }
        }
        .font(.subheadline)
    }

    private func tagSection(_ items: [String]) -> some View {
        LazyVGrid(
            columns: [
                GridItem(.adaptive(minimum: 100))
            ],
            alignment: .leading,
            spacing: 8
        ) {
            ForEach(items, id: \.self) { item in
                Text(item)
                    .font(.caption)
                    .padding(10)
                    .frame(maxWidth: .infinity)
                    .background(Color.purple.opacity(0.15))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 8)
                    )
            }
        }
    }
}
