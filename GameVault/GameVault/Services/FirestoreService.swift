//
//  FirestoreService.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/11/26.
//


import Foundation
import Combine
import FirebaseAuth
import FirebaseFirestore

@MainActor
class FirestoreService: ObservableObject {

    @Published private(set) var savedGames: [FirestoreSavedGame] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private var listener: ListenerRegistration?
    private var currentUserID: String?
    private var listenerID = UUID()

    private var db: Firestore {
        Firestore.firestore()
    }

    // Start listening to the authenticated user's library
    func startListening(userID: String) {
        stopListening()

        currentUserID = userID
        isLoading = true

        let activeListenerID = listenerID

        listener = db.collection("users")
            .document(userID)
            .collection("games")
            .order(by: "dateAdded", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in

                Task { @MainActor in
                    guard let self,
                          self.listenerID == activeListenerID,
                          Auth.auth().currentUser?.uid == userID else {
                        return
                    }

                    self.isLoading = false

                    if let error {
                        self.errorMessage = error.localizedDescription
                        return
                    }

                    do {
                        self.savedGames = try snapshot?.documents.map {
                            try $0.data(as: FirestoreSavedGame.self)
                        } ?? []

                        self.errorMessage = nil
                    } catch {
                        self.errorMessage = error.localizedDescription
                    }
                }
            }
    }

    // Stop listening and clear the current library
    func stopListening() {
        listener?.remove()
        listener = nil
        listenerID = UUID()

        currentUserID = nil
        savedGames = []
        isLoading = false
        errorMessage = nil
    }

    // Get the authenticated user's games collection
    private func gamesCollection() throws -> CollectionReference {
        guard let userID = currentUserID,
              Auth.auth().currentUser?.uid == userID else {
            throw NSError(
                domain: "GameVault",
                code: 401,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "You must be signed in to manage your library."
                ]
            )
        }

        return db.collection("users")
            .document(userID)
            .collection("games")
    }

    // Add a game to the user's library
    func addGame(_ game: Game) async throws {
        let savedGame = FirestoreSavedGame(game: game)

        let data = try Firestore.Encoder().encode(savedGame)

        try await gamesCollection()
            .document(String(game.id))
            .setData(data, merge: true)
    }

    // Remove a game from the user's library
    func removeGame(gameID: Int) async throws {
        try await gamesCollection()
            .document(String(gameID))
            .delete()
    }

    // Update a game's status
    func updateStatus(
        gameID: Int,
        to status: GameStatus
    ) async throws {
        try await gamesCollection()
            .document(String(gameID))
            .updateData([
                "status": status.rawValue
            ])
    }
}
