//
//  MyVaultView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI
import FirebaseAuth

struct MyVaultView: View {

    @EnvironmentObject private var authService: AuthService
    @EnvironmentObject private var firestoreService: FirestoreService

    @State private var isUpdatingLibrary = false

    private var savedGames: [FirestoreSavedGame] {
        firestoreService.savedGames
    }

    @State private var selectedStatus: GameStatus?
    @State private var showLibraryError = false
    @State private var libraryError = ""
    @State private var randomGameID: Int?

    private var filteredGames: [FirestoreSavedGame] {
        guard let selectedStatus else {
            return savedGames
        }
        

        return savedGames.filter {
            $0.status == selectedStatus.rawValue
        }
    }
    
    private var backlogGames: [FirestoreSavedGame] {
        savedGames.filter {
            $0.status == GameStatus.backlog.rawValue
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {

                if firestoreService.isLoading {
                    ProgressView("Loading your vault...")
                        .tint(.purple)
                } else if let error = firestoreService.errorMessage {
                    ContentUnavailableView(
                        "Unable to Load Library",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )
                } else if savedGames.isEmpty {
                    ContentUnavailableView(
                        "Your Vault is Empty",
                        systemImage: "gamecontroller",
                        description: Text(
                            "Discover and save games to build your personal library."
                        )
                    )
                } else {

                    randomGamePicker
                    
                    statusFilters

                    if filteredGames.isEmpty {
                        ContentUnavailableView(
                            "No Games Found",
                            systemImage: "gamecontroller",
                            description: Text(
                                "There are no games with this status."
                            )
                        )
                    } else {
                        List {
                            Section {
                                ForEach(filteredGames, id: \.gameId) { game in
                                    gameRow(game)
                                        .listRowBackground(
                                            Color.white.opacity(0.04)
                                        )
                                }
                                .onDelete(perform: deleteGames)
                            } header: {
                                Text("\(filteredGames.count) Saved Games")
                            }
                        }
                        .listStyle(.insetGrouped)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            .background(
                Color(red: 0.06, green: 0.08, blue: 0.12)
            )
            .navigationTitle("My Vault")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        if let email = authService.user?.email {
                            Text(email)
                        }

                        Button(role: .destructive) {
                            authService.logout()

                            if !authService.errorMessage.isEmpty {
                                libraryError = authService.errorMessage
                                showLibraryError = true
                            }
                        } label: {
                            Label("Log Out", systemImage: "rectangle.portrait.and.arrow.right")
                        }
                    } label: {
                        Image(systemName: "gearshape")
                            .foregroundStyle(.purple)
                    }
                }
            }
            .navigationDestination(item: $randomGameID) { gameId in
                SavedGameDetailsView(gameId: gameId)
            }
            .alert("Library Error", isPresented: $showLibraryError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(libraryError)
            }
        }
    }
    
    private var randomGamePicker: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: "shuffle")
                    .font(.title2)
                    .foregroundStyle(.purple)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Can't decide what to play?")
                        .font(.headline)

                    Text("Let GameVault pick a game from your backlog.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            Button {
                randomGameID = backlogGames.randomElement()?.gameId
            } label: {
                Label(
                    "Pick a Random Game",
                    systemImage: "shuffle"
                )
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(
                    backlogGames.isEmpty
                        ? Color.gray.opacity(0.2)
                        : Color.purple
                )
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .buttonStyle(.plain)
            .disabled(backlogGames.isEmpty)

            Text(
                backlogGames.isEmpty
                    ? "Add games to your backlog to use this feature."
                    : "\(backlogGames.count) games in your backlog"
            )
            .font(.caption)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity)
        }
        .padding()
        .background(Color.purple.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.purple.opacity(0.3))
        }
        .padding(.horizontal)
    }

    private var statusFilters: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {

                filterButton("All", status: nil)

                ForEach(GameStatus.allCases) { status in
                    filterButton(
                        status.rawValue,
                        status: status
                    )
                }
            }
            .padding(.horizontal)
        }
    }

    private func filterButton(
        _ title: String,
        status: GameStatus?
    ) -> some View {
        Button {
            selectedStatus = status
        } label: {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 9)
                .background(
                    selectedStatus == status
                        ? Color.purple
                        : Color.white.opacity(0.08)
                )
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private func gameRow(_ game: FirestoreSavedGame) -> some View {
        HStack(spacing: 14) {
            NavigationLink {
                SavedGameDetailsView(gameId: game.gameId)
            } label: {
                HStack(spacing: 14) {
                    CachedAsyncImage(
                        url: URL(string: game.backgroundImage ?? "")
                    ) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ZStack {
                            Color.gray.opacity(0.2)

                            Image(systemName: "gamecontroller")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(width: 90, height: 70)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                    Text(game.name)
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Spacer()
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            statusMenu(for: game)
        }
        .padding(.vertical, 4)
    }

    private func statusMenu(for game: FirestoreSavedGame) -> some View {
        let currentStatus = GameStatus(rawValue: game.status)
            ?? .wishlist

        return Menu {
            ForEach(GameStatus.allCases) { status in
                Button {
                    updateStatus(game, to: status)
                } label: {
                    Label(
                        status.rawValue,
                        systemImage: status.icon
                    )
                }
            }
        } label: {
            HStack(spacing: 5) {
                Image(systemName: currentStatus.icon)

                Text(currentStatus.rawValue)

                Image(systemName: "chevron.down")
                    .font(.caption2)
            }
            .font(.caption)
            .fontWeight(.medium)
            .foregroundStyle(currentStatus.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(currentStatus.color.opacity(0.12))
            .clipShape(Capsule())
        }
        .buttonStyle(.borderless)
    }

    private func updateStatus(
        _ game: FirestoreSavedGame,
        to status: GameStatus
    ) {
        guard !isUpdatingLibrary else { return }

        isUpdatingLibrary = true

        Task {
            defer { isUpdatingLibrary = false }

            do {
                try await firestoreService.updateStatus(
                    gameID: game.gameId,
                    to: status
                )
            } catch {
                libraryError = error.localizedDescription
                showLibraryError = true
            }
        }
    }

    private func deleteGames(at offsets: IndexSet) {
        guard !isUpdatingLibrary else { return }

        let gameIDs = offsets.map {
            filteredGames[$0].gameId
        }

        isUpdatingLibrary = true

        Task {
            defer { isUpdatingLibrary = false }

            do {
                for gameID in gameIDs {
                    try await firestoreService.removeGame(
                        gameID: gameID
                    )
                }
            } catch {
                libraryError = error.localizedDescription
                showLibraryError = true
            }
        }
    }
}

#Preview {
    MyVaultView()
        .environmentObject(AuthService())
        .environmentObject(FirestoreService())
}
