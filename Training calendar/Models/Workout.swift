//
//  Workout.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import Foundation

struct Workout: Identifiable, Decodable, Hashable {
    /// Use backend key as stable identifier for predictable equality.
    var id: String { workoutKey }
    let workoutKey: String
    let workoutActivityType: String
    let workoutStartDate: String
    
    enum CodingKeys: String, CodingKey {
        case workoutKey, workoutActivityType, workoutStartDate
    }
    
    var activityType: WorkoutActivityType? {
        return WorkoutActivityType(rawValue: workoutActivityType)
    }
    
    static func == (lhs: Workout, rhs: Workout) -> Bool {
        lhs.workoutKey == rhs.workoutKey
        && lhs.workoutActivityType == rhs.workoutActivityType
        && lhs.workoutStartDate == rhs.workoutStartDate
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(workoutKey)
        hasher.combine(workoutActivityType)
        hasher.combine(workoutStartDate)
    }
}
