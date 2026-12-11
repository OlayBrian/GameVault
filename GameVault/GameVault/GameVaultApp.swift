//
//  GameVaultApp.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/3/26.
//

import SwiftUI
import SwiftData
import FirebaseCore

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

    var body: some Scene {
        WindowGroup {
            Group {
                if authService.isLoading {
                    ProgressView()
                        .tint(.purple)
                } else if authService.user != nil {
                    ContentView()
                } else {
                    LoginView()
                }
            }
            .environmentObject(authService)
            .preferredColorScheme(.dark)
            .task {
                authService.startListening()
            }
        }
        .modelContainer(for: SavedGame.self)
    }
}
