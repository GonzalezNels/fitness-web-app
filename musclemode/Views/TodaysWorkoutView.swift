//
//  TodaysWorkoutView.swift
//  musclemode
//
//  Today's workout list view
//

import SwiftUI

struct TodaysWorkoutView: View {
    @ObservedObject var workoutViewModel: WorkoutViewModel
    @State private var selectedExercise: WorkoutExercise?
    @State private var showSuccessAlert = false
    @State private var showErrorAlert = false
    
    var body: some View {
        Group {
            if let workout = workoutViewModel.currentWorkout {
                ScrollView {
                    VStack(spacing: 20) {
                        // Summary header
                        VStack(spacing: 8) {
                            Text("\(workout.mode.displayName) · \(workout.focus.displayName)")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            Text("\(workout.totalExercises) exercises")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            if workout.totalExercises > 0 {
                                Text("\(workout.completedCount)/\(workout.totalExercises) completed")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .padding(.top, 4)
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                        .padding(.horizontal)
                        .padding(.top)
                        
                        // Exercise list
                        ForEach(workout.exercises) { exercise in
                            ExerciseRowView(
                                exercise: exercise,
                                onToggle: {
                                    workoutViewModel.toggleExerciseCompletion(exercise.id)
                                },
                                onTap: {
                                    selectedExercise = exercise
                                }
                            )
                        }
                        .padding(.horizontal)
                        
                        // Complete workout button
                        if workout.isComplete {
                            Button(action: {
                                Task {
                                    await workoutViewModel.updateAndSaveWorkout()
                                }
                            }) {
                                HStack {
                                    if workoutViewModel.isLoading {
                                        ProgressView()
                                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    }
                                    Text(workoutViewModel.isLoading ? "Saving..." : "Workout Complete! 🎉")
                                        .fontWeight(.semibold)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(workoutViewModel.isLoading ? Color.gray : Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                            }
                            .disabled(workoutViewModel.isLoading)
                            .padding(.horizontal)
                            .padding(.bottom)
                        }
                    }
                }
                .navigationTitle("Today's Workout")
                .navigationBarTitleDisplayMode(.large)
                .sheet(item: $selectedExercise) { exercise in
                    NavigationStack {
                        ExerciseDetailView(exercise: exercise)
                    }
                }
                .onChange(of: workoutViewModel.workoutSavedSuccessfully) { _, newValue in
                    if newValue {
                        showSuccessAlert = true
                    }
                }
                .onChange(of: workoutViewModel.errorMessage) { _, newValue in
                    if newValue != nil {
                        showErrorAlert = true
                    }
                }
                .alert("Workout Saved!", isPresented: $showSuccessAlert) {
                    Button("OK") {
                        workoutViewModel.workoutSavedSuccessfully = false
                    }
                } message: {
                    Text("Your workout has been saved to history.")
                }
                .alert("Error", isPresented: $showErrorAlert) {
                    Button("OK") {
                        workoutViewModel.errorMessage = nil
                    }
                } message: {
                    Text(workoutViewModel.errorMessage ?? "")
                }
            } else {
                VStack {
                    Text("No workout generated yet")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    Text("Go to Workout Setup to generate a workout")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.top, 4)
                }
                .navigationTitle("Today's Workout")
            }
        }
    }
}

struct ExerciseRowView: View {
    let exercise: WorkoutExercise
    let onToggle: () -> Void
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                // Completion checkbox
                Button(action: onToggle) {
                    Image(systemName: exercise.completed ? "checkmark.circle.fill" : "circle")
                        .font(.title2)
                        .foregroundColor(exercise.completed ? .green : .gray)
                }
                .buttonStyle(.plain)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(exercise.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    HStack {
                        Text("\(exercise.sets) sets × \(exercise.reps) reps")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Text("•")
                            .foregroundColor(.secondary)
                        
                        Text(exercise.muscleGroup)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(exercise.completed ? Color.green.opacity(0.1) : Color(.systemBackground))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(exercise.completed ? Color.green : Color(.systemGray4), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        TodaysWorkoutView(workoutViewModel: WorkoutViewModel())
    }
}

