//
//  HistoryViewModel.swift
//  musclemode
//
//  ViewModel for workout history
//

import Foundation

@MainActor
class HistoryViewModel: ObservableObject {
    @Published var workouts: [Workout] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let workoutRepository = WorkoutRepository()
    
    func loadWorkouts(for userId: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            workouts = try await workoutRepository.fetchRecentWorkouts(for: userId, limit: 10)
            print("📊 Loaded \(workouts.count) workouts for user: \(userId)")
            if workouts.isEmpty {
                print("⚠️ No workouts found. Make sure workouts are being saved with the correct userId.")
            }
        } catch {
            errorMessage = "Failed to load workout history: \(error.localizedDescription)"
            print("❌ Error loading workouts: \(error)")
        }
        
        isLoading = false
    }
}

