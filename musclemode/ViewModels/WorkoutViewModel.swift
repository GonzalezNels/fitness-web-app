//
//  WorkoutViewModel.swift
//  musclemode
//
//  ViewModel for workout generation and management
//

import Foundation
import Combine

@MainActor
class WorkoutViewModel: ObservableObject {
    @Published var selectedMode: EquipmentMode?
    @Published var selectedFocus: WorkoutFocus?
    @Published var currentWorkout: Workout?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var workoutSavedSuccessfully: Bool = false
    
    private let apiService = ExerciseAPIService()
    private let workoutRepository = WorkoutRepository()
    private var userId: String?
    
    func setUserId(_ userId: String) {
        self.userId = userId
    }
    
    // Generate a workout based on selected mode and focus
    func generateWorkout() async {
        guard let mode = selectedMode,
              let focus = selectedFocus,
              let userId = userId else {
            errorMessage = "Please select mode and focus"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        // Try to fetch from API
        var exercises: [Exercise]
        do {
            exercises = try await apiService.fetchExercises(mode: mode, focus: focus)
        } catch {
            // Fallback to mock data if API fails
            print("API call failed, using mock data: \(error.localizedDescription)")
            exercises = apiService.generateMockExercises(mode: mode, focus: focus)
        }
        
        // Convert to WorkoutExercises
        let workoutExercises = exercises.map { WorkoutExercise(from: $0) }
        
        // Create workout
        let workout = Workout(
            userId: userId,
            date: Date(),
            mode: mode,
            focus: focus,
            exercises: workoutExercises
        )
        
        currentWorkout = workout
        isLoading = false
    }
    
    // Toggle exercise completion
    func toggleExerciseCompletion(_ exerciseId: String) {
        guard var workout = currentWorkout else { return }
        
        if let index = workout.exercises.firstIndex(where: { $0.id == exerciseId }) {
            workout.exercises[index].completed.toggle()
            currentWorkout = workout
        }
    }
    
    // Save workout to Firestore
    func saveWorkout() async {
        guard let workout = currentWorkout else { return }
        
        do {
            try await workoutRepository.saveWorkout(workout)
        } catch {
            errorMessage = "Failed to save workout: \(error.localizedDescription)"
        }
    }
    
    // Update and save workout
    func updateAndSaveWorkout() async {
        guard var workout = currentWorkout else { return }
        
        isLoading = true
        errorMessage = nil
        workoutSavedSuccessfully = false
        
        do {
            // Save the workout (this will create a new document if id is nil)
            try await workoutRepository.saveWorkout(workout)
            
            // If workout didn't have an ID, we need to fetch it back to get the ID
            // For now, we'll just mark as saved successfully
            workoutSavedSuccessfully = true
            print("✅ Workout saved successfully for user: \(workout.userId)")
        } catch {
            errorMessage = "Failed to save workout: \(error.localizedDescription)"
            print("❌ Error saving workout: \(error)")
        }
        
        isLoading = false
    }
    
    // Clear current workout (for starting a new one)
    func clearWorkout() {
        currentWorkout = nil
        selectedMode = nil
        selectedFocus = nil
    }
}

