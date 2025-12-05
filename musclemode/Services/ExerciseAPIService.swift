//
//  ExerciseAPIService.swift
//  musclemode
//
//  Service for fetching exercise data from external API (ExerciseDB)
//

import Foundation

class ExerciseAPIService {
    // TODO: Add your ExerciseDB API key here
    // You can get a free API key from RapidAPI: https://rapidapi.com/justin-WFnsXH_t6/api/exercisedb
    private let apiKey = "49f84c673dmshf4333304a113aedp1634b4jsn1f07c109b632"
    private let baseURL = "https://exercisedb.p.rapidapi.com"
    
    // Fetch exercises based on mode and focus
    func fetchExercises(mode: EquipmentMode, focus: WorkoutFocus) async throws -> [Exercise] {
        // For demo purposes, we'll use a combination of API calls and filtering
        // ExerciseDB doesn't directly support equipment filtering, so we'll filter client-side
        
        var allExercises: [Exercise] = []
        
        // Fetch exercises for each target muscle group
        for muscle in focus.targetMuscles {
            let exercises = try await fetchExercisesByMuscle(muscle: muscle)
            allExercises.append(contentsOf: exercises)
        }
        
        // Remove duplicates and filter by equipment mode
        var uniqueExercises = Array(Set(allExercises))
        uniqueExercises = filterExercisesByMode(uniqueExercises, mode: mode)
        
        // Limit to 6-8 exercises for a workout
        return Array(uniqueExercises.prefix(8))
    }
    
    // Fetch exercises by muscle group
    private func fetchExercisesByMuscle(muscle: String) async throws -> [Exercise] {
        let urlString = "\(baseURL)/exercises/target/\(muscle.lowercased())"
        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue(apiKey, forHTTPHeaderField: "X-RapidAPI-Key")
        request.setValue("exercisedb.p.rapidapi.com", forHTTPHeaderField: "X-RapidAPI-Host")
        request.httpMethod = "GET"
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }
        
        let apiExercises = try JSONDecoder().decode([ExerciseDBResponse].self, from: data)
        
        return apiExercises.compactMap { apiExercise -> Exercise? in
            guard let name = apiExercise.name,
                  let muscleGroup = apiExercise.muscle else {
                return nil
            }
            
            // Generate a unique ID
            let id = "\(name)-\(muscleGroup)".replacingOccurrences(of: " ", with: "-").lowercased()
            
            // Parse instructions
            var instructions: [String]? = nil
            if let instructionsString = apiExercise.instructions {
                instructions = instructionsString.components(separatedBy: "\n").filter { !$0.isEmpty }
            }
            
            return Exercise(
                id: id,
                name: name,
                muscleGroup: muscleGroup.capitalized,
                description: instructions?.first,
                equipment: apiExercise.equipment?.capitalized,
                difficulty: apiExercise.difficulty?.capitalized,
                instructions: instructions
            )
        }
    }
    
    // Filter exercises based on equipment mode
    private func filterExercisesByMode(_ exercises: [Exercise], mode: EquipmentMode) -> [Exercise] {
        switch mode {
        case .gym:
            // Gym: prefer exercises with equipment, but allow bodyweight
            return exercises
        case .home:
            // Home: prefer bodyweight or minimal equipment (dumbbells, resistance bands)
            return exercises.filter { exercise in
                guard let equipment = exercise.equipment?.lowercased() else { return true }
                let allowedEquipment = ["body weight", "dumbbell", "resistance band", "kettlebell", "barbell"]
                return allowedEquipment.contains { equipment.contains($0) } || equipment.isEmpty
            }
        case .noEquipment:
            // No Equipment: only bodyweight exercises
            return exercises.filter { exercise in
                guard let equipment = exercise.equipment?.lowercased() else { return true }
                return equipment.contains("body weight") || equipment.isEmpty
            }
        }
    }
    
    // Fallback: Generate mock exercises if API fails (for demo/testing)
    func generateMockExercises(mode: EquipmentMode, focus: WorkoutFocus) -> [Exercise] {
        let mockExercises: [Exercise] = [
            Exercise(id: "1", name: "Push-ups", muscleGroup: "Chest", description: "Classic bodyweight chest exercise", equipment: "Body Weight", difficulty: "Beginner", instructions: ["Start in plank position", "Lower body until chest nearly touches floor", "Push back up"]),
            Exercise(id: "2", name: "Pull-ups", muscleGroup: "Back", description: "Upper body pulling exercise", equipment: "Body Weight", difficulty: "Intermediate", instructions: ["Hang from bar", "Pull body up until chin over bar", "Lower with control"]),
            Exercise(id: "3", name: "Squats", muscleGroup: "Quadriceps", description: "Fundamental lower body exercise", equipment: "Body Weight", difficulty: "Beginner", instructions: ["Stand with feet shoulder-width", "Lower hips back and down", "Return to standing"]),
            Exercise(id: "4", name: "Plank", muscleGroup: "Abs", description: "Core strengthening exercise", equipment: "Body Weight", difficulty: "Beginner", instructions: ["Hold body in straight line", "Engage core", "Hold for time"]),
            Exercise(id: "5", name: "Lunges", muscleGroup: "Quadriceps", description: "Unilateral leg exercise", equipment: "Body Weight", difficulty: "Beginner", instructions: ["Step forward into lunge", "Lower back knee toward ground", "Push back to start"]),
            Exercise(id: "6", name: "Dumbbell Press", muscleGroup: "Chest", description: "Chest exercise with weights", equipment: "Dumbbell", difficulty: "Intermediate", instructions: ["Lie on bench", "Press dumbbells up", "Lower with control"])
        ]
        
        // Filter by focus
        let filtered = mockExercises.filter { exercise in
            focus.targetMuscles.contains { target in
                exercise.muscleGroup.lowercased().contains(target.lowercased())
            }
        }
        
        // Filter by mode
        return filterExercisesByMode(filtered, mode: mode)
    }
}

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError
    case noData
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL"
        case .invalidResponse:
            return "Invalid API response"
        case .decodingError:
            return "Failed to decode API response"
        case .noData:
            return "No data received from API"
        }
    }
}

