//
//  AuthService.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/9/26.
//

import Foundation
import Combine
import FirebaseAuth

@MainActor
class AuthService: ObservableObject {

    @Published var user: User?
    @Published var isLoading = true
    @Published var errorMessage = ""

    private var authListener: AuthStateDidChangeListenerHandle?

    // Monitor authentication state
    func startListening() {
        guard authListener == nil else { return }

        authListener = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            self?.user = user
            self?.isLoading = false
        }
    }

    // Create a new account
    func signUp(email: String, password: String) async {
        errorMessage = ""

        do {
            _ = try await Auth.auth().createUser(
                withEmail: email,
                password: password
            )
        } catch {
            let nsError = error as NSError

            print("Firebase Auth Error:")
            print("Domain: \(nsError.domain)")
            print("Code: \(nsError.code)")
            print("Details: \(nsError.userInfo)")

            errorMessage = error.localizedDescription
        }
    }

    // Log into an existing account
    func login(email: String, password: String) async {
        errorMessage = ""

        do {
            _ = try await Auth.auth().signIn(
                withEmail: email,
                password: password
            )
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // Log out of the current account
    func logout() {
        errorMessage = ""

        do {
            try Auth.auth().signOut()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
