//
//  Exercise.swift
//  musclemode
//
//  Exercise model representing a single exercise from the API
//

import Foundation

struct Exercise: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let muscleGroup: String
    let description: String?
    let equipment: String?
    let difficulty: String?
    let instructions: [String]?
    
    // Default sets and reps based on exercise type
    var defaultSets: Int {
        return 3
    }
    
    var defaultReps: Int {
        switch muscleGroup.lowercased() {
        case "biceps", "triceps", "shoulders":
            return 12
        case "chest", "back":
            return 10
        case "quadriceps", "hamstrings", "glutes":
            return 8
        default:
            return 10
        }
    }
}

// API Response models for ExerciseDB
struct ExerciseDBResponse: Codable {
    let name: String?
    let type: String?
    let muscle: String?
    let equipment: String?
    let difficulty: String?
    let instructions: String?
}

