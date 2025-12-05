//
//  SettingsViewModel.swift
//  musclemode
//
//  ViewModel for user settings
//

import Foundation
import FirebaseFirestore

@MainActor
class SettingsViewModel: ObservableObject {
    @Published var preferredMode: EquipmentMode = .home
    @Published var preferredDifficulty: String = "Beginner"
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let db = Firestore.firestore()
    
    func loadSettings(for userId: String) async {
        isLoading = true
        
        do {
            let doc = try await db.collection("users").document(userId).getDocument()
            if let data = doc.data() {
                if let modeString = data["preferredMode"] as? String,
                   let mode = EquipmentMode(rawValue: modeString) {
                    preferredMode = mode
                }
                if let difficulty = data["preferredDifficulty"] as? String {
                    preferredDifficulty = difficulty
                }
            }
        } catch {
            errorMessage = "Failed to load settings: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func saveSettings(for userId: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await db.collection("users").document(userId).setData([
                "preferredMode": preferredMode.rawValue,
                "preferredDifficulty": preferredDifficulty
            ], merge: true)
        } catch {
            errorMessage = "Failed to save settings: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}

