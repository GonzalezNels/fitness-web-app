//
//  ExerciseDetailView.swift
//  musclemode
//
//  Exercise detail view
//

import SwiftUI

struct ExerciseDetailView: View {
    let exercise: WorkoutExercise
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text(exercise.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    HStack(spacing: 16) {
                        Label(exercise.muscleGroup, systemImage: "figure.strengthtraining.traditional")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        if let equipment = exercise.equipment {
                            Label(equipment, systemImage: "wrench.and.screwdriver")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top)
                
                Divider()
                
                // Sets and Reps
                VStack(alignment: .leading, spacing: 12) {
                    Text("Workout Details")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Sets")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text("\(exercise.sets)")
                                .font(.title2)
                                .fontWeight(.semibold)
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .leading) {
                            Text("Reps")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text("\(exercise.reps)")
                                .font(.title2)
                                .fontWeight(.semibold)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
                
                // Description
                if let description = exercise.description, !description.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("How to Perform")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        Text(description)
                            .font(.body)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                            .padding(.horizontal)
                    }
                }
                
                Spacer()
            }
        }
        .navigationTitle("Exercise Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ExerciseDetailView(
            exercise: WorkoutExercise(
                id: "1",
                exerciseId: "1",
                name: "Push-ups",
                muscleGroup: "Chest",
                sets: 3,
                reps: 10,
                completed: false,
                equipment: "Body Weight",
                description: "Classic bodyweight chest exercise. Start in plank position, lower body until chest nearly touches floor, then push back up."
            )
        )
    }
}

