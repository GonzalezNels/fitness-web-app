//
//  SettingsView.swift
//  musclemode
//
//  Settings screen
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var settingsViewModel = SettingsViewModel()
    @ObservedObject var authViewModel: AuthViewModel
    let userId: String
    
    var body: some View {
        Form {
            Section("Preferences") {
                Picker("Default Equipment Mode", selection: $settingsViewModel.preferredMode) {
                    ForEach(EquipmentMode.allCases, id: \.self) { mode in
                        Text(mode.displayName).tag(mode)
                    }
                }
                
                Picker("Difficulty", selection: $settingsViewModel.preferredDifficulty) {
                    Text("Beginner").tag("Beginner")
                    Text("Intermediate").tag("Intermediate")
                    Text("Advanced").tag("Advanced")
                }
            }
            
            Section {
                Button(action: {
                    Task {
                        await settingsViewModel.saveSettings(for: userId)
                    }
                }) {
                    HStack {
                        if settingsViewModel.isLoading {
                            ProgressView()
                        }
                        Text("Save Settings")
                    }
                }
                .disabled(settingsViewModel.isLoading)
            }
            
            Section {
                Button(role: .destructive, action: {
                    authViewModel.signOut()
                }) {
                    Text("Sign Out")
                }
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await settingsViewModel.loadSettings(for: userId)
        }
        .alert("Error", isPresented: .constant(settingsViewModel.errorMessage != nil)) {
            Button("OK") {
                settingsViewModel.errorMessage = nil
            }
        } message: {
            Text(settingsViewModel.errorMessage ?? "")
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView(
            authViewModel: AuthViewModel(),
            userId: "test-user-id"
        )
    }
}

