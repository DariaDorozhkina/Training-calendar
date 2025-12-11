//
//  Workout.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import Foundation

struct Workout: Identifiable, Decodable {
    let id = UUID()
    let workoutKey: String
    let workoutActivityType: String
    let workoutStartDate: String
    
    enum CodingKeys: String, CodingKey {
        case workoutKey, workoutActivityType, workoutStartDate
    }
    
    var activityType: WorkoutActivityType? {
        return WorkoutActivityType(rawValue: workoutActivityType)
    }
}
