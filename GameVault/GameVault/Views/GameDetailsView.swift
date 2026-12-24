//
//  GameDetailsView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct GameDetailsView: View {
    let game: Game
    
    let detailsAlreadyLoaded: Bool

    init(game: Game, detailsAlreadyLoaded: Bool = false) {
        self.game = game
        self.detailsAlreadyLoaded = detailsAlreadyLoaded
    }

    @StateObject private var viewModel = GameDetailsViewModel()
    @EnvironmentObject private var firestoreService: FirestoreService
    @State private var isUpdatingLibrary = false

    @State private var showLibraryError = false
    @State private var libraryError = ""

    private var displayedGame: Game {
        viewModel.game ?? game
    }
    
    private var savedGame: FirestoreSavedGame? {
        firestoreService.savedGames.first { $0.gameId == game.id }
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
                
                vaultButton
                    .disabled(
                            isUpdatingLibrary ||
                            firestoreService.isLoading ||
                            firestoreService.errorMessage != nil
                        )

                    if let savedGame {
                        statusMenu(for: savedGame)
                            .disabled(
                                isUpdatingLibrary ||
                                firestoreService.isLoading ||
                                firestoreService.errorMessage != nil
                            )
                    }
                
                Divider()

                Text("About the Game")
                    .font(.title2)
                    .fontWeight(.bold)

                if viewModel.isLoading ||
                    (!detailsAlreadyLoaded &&
                     viewModel.game == nil &&
                     viewModel.errorMessage == nil) {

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
            if !detailsAlreadyLoaded {
                await viewModel.fetchDetails(id: game.id)
            }
        }
        .alert("Library Error", isPresented: $showLibraryError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(libraryError)
        }
    }
    
    private func statusMenu(for savedGame: FirestoreSavedGame) -> some View {
        let currentStatus = GameStatus(rawValue: savedGame.status)
            ?? .wishlist

        return Menu {
            ForEach(GameStatus.allCases) { status in
                Button {
                    updateStatus(savedGame, to: status)
                } label: {
                    Label(status.rawValue, systemImage: status.icon)
                }
            }
        } label: {
            HStack {
                Label(
                    currentStatus.rawValue,
                    systemImage: currentStatus.icon
                )

                Spacer()

                Image(systemName: "chevron.down")
            }
            .fontWeight(.semibold)
            .foregroundStyle(currentStatus.color)
            .padding(14)
            .background(currentStatus.color.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
    private func updateStatus(
        _ savedGame: FirestoreSavedGame,
        to status: GameStatus
    ) {
        guard !isUpdatingLibrary else { return }

        isUpdatingLibrary = true

        Task {
            defer { isUpdatingLibrary = false }

            do {
                try await firestoreService.updateStatus(
                    gameID: savedGame.gameId,
                    to: status
                )
            } catch {
                libraryError = error.localizedDescription
                showLibraryError = true
            }
        }
    }
    private var vaultButton: some View {
        Button {
            toggleSavedGame()
        } label: {
            Label(
                savedGame == nil
                    ? "Add to My Vault"
                    : "Remove from My Vault",
                systemImage: savedGame == nil
                    ? "plus.circle.fill"
                    : "checkmark.circle.fill"
            )
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding(14)
            .background(
                savedGame == nil
                    ? Color.purple
                    : Color.green.opacity(0.15)
            )
            .foregroundStyle(
                savedGame == nil
                    ? Color.white
                    : Color.green
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .disabled(
            isUpdatingLibrary ||
            firestoreService.isLoading ||
            firestoreService.errorMessage != nil
        )
    }
    
    private func toggleSavedGame() {
        guard !isUpdatingLibrary,
              !firestoreService.isLoading,
              firestoreService.errorMessage == nil else {
            return
        }

        isUpdatingLibrary = true

        let existingGameID = savedGame?.gameId
        let gameToSave = displayedGame

        Task {
            defer { isUpdatingLibrary = false }

            do {
                if let existingGameID {
                    try await firestoreService.removeGame(
                        gameID: existingGameID
                    )
                } else {
                    try await firestoreService.addGame(gameToSave)
                }
            } catch {
                libraryError = error.localizedDescription
                showLibraryError = true
            }
        }
    }
    private var coverImage: some View {
        GeometryReader { geometry in
            CachedAsyncImage(
                url: URL(string: displayedGame.backgroundImage ?? ""),
                upgradeQuality: true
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
