//
//  WorkoutExercise.swift
//  musclemode
//
//  Exercise within a workout with completion tracking
//

import Foundation

struct WorkoutExercise: Identifiable, Codable, Hashable {
    let id: String
    let exerciseId: String
    let name: String
    let muscleGroup: String
    let sets: Int
    let reps: Int
    var completed: Bool
    let equipment: String?
    let description: String?
    
    // Convenience initializer from Exercise
    init(from exercise: Exercise, sets: Int? = nil, reps: Int? = nil) {
        self.id = UUID().uuidString
        self.exerciseId = exercise.id
        self.name = exercise.name
        self.muscleGroup = exercise.muscleGroup
        self.sets = sets ?? exercise.defaultSets
        self.reps = reps ?? exercise.defaultReps
        self.completed = false
        self.equipment = exercise.equipment
        self.description = exercise.description
    }
    
    // Full initializer for decoding from Firestore
    init(id: String, exerciseId: String, name: String, muscleGroup: String, sets: Int, reps: Int, completed: Bool, equipment: String?, description: String?) {
        self.id = id
        self.exerciseId = exerciseId
        self.name = name
        self.muscleGroup = muscleGroup
        self.sets = sets
        self.reps = reps
        self.completed = completed
        self.equipment = equipment
        self.description = description
    }
}

