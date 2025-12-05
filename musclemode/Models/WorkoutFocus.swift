//
//  WorkoutFocus.swift
//  musclemode
//
//  Workout focus enum for targeting specific muscle groups
//

import Foundation

enum WorkoutFocus: String, Codable, CaseIterable {
    case fullBody = "Full Body"
    case upper = "Upper"
    case lower = "Lower"
    case push = "Push"
    case pull = "Pull"
    case legs = "Legs"
    
    var displayName: String {
        return self.rawValue
    }
    
    // Map to API-compatible muscle group names
    var targetMuscles: [String] {
        switch self {
        case .fullBody:
            return ["chest", "back", "shoulders", "biceps", "triceps", "quadriceps", "hamstrings", "calves", "abs"]
        case .upper:
            return ["chest", "back", "shoulders", "biceps", "triceps"]
        case .lower:
            return ["quadriceps", "hamstrings", "calves", "glutes"]
        case .push:
            return ["chest", "shoulders", "triceps"]
        case .pull:
            return ["back", "biceps", "lats"]
        case .legs:
            return ["quadriceps", "hamstrings", "calves", "glutes"]
        }
    }
}

