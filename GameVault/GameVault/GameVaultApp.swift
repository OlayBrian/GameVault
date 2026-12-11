//
//  GameVaultApp.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/3/26.
//

import SwiftUI
//import SwiftData
import FirebaseCore
import FirebaseAuth

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        FirebaseApp.configure()
        return true
    }
}

@main
struct GameVaultApp: App {

    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    @StateObject private var authService = AuthService()
    @StateObject private var firestoreService = FirestoreService()

    var body: some Scene {
        WindowGroup {
            Group {
                if authService.isLoading {
                    ProgressView()
                        .tint(.purple)
                } else if let user = authService.user {
                    ContentView()
                        .id(user.uid)
                } else {
                    LoginView()
                }
            }
            .environmentObject(authService)
            .environmentObject(firestoreService)
            .preferredColorScheme(.dark)
            .task {
                authService.startListening()
            }
            .onChange(of: authService.user?.uid, initial: true) { _, userID in
                if let userID {
                    firestoreService.startListening(userID: userID)
                } else {
                    firestoreService.stopListening()
                }
            }
        }
        //.modelContainer(for: SavedGame.self)
    }
}
