//
//  musclemodeApp.swift
//  musclemode
//

import SwiftUI
import FirebaseCore

@main
struct musclemodeApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @State private var showSplash = true
    
    init() {
        // TODO: Add Firebase configuration
        // Make sure to add GoogleService-Info.plist to your project
        // FirebaseApp.configure() should be called here
        // For now, we'll initialize Firebase when the app launches
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            Group {
                if showSplash {
                    SplashView()
                        .onAppear {
                            // Show splash for 2 seconds
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                withAnimation {
                                    showSplash = false
                                }
                            }
                        }
                } else if authViewModel.isAuthenticated {
                    MainTabView()
                } else {
                    AuthView()
                }
            }
            .environmentObject(authViewModel)
        }
    }
}
