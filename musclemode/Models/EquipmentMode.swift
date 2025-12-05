//
//  EquipmentMode.swift
//  musclemode
//
//  Equipment mode enum for workout generation
//

import Foundation

enum EquipmentMode: String, Codable, CaseIterable {
    case gym = "Gym"
    case home = "Home"
    case noEquipment = "No Equipment"
    
    var displayName: String {
        return self.rawValue
    }
}

