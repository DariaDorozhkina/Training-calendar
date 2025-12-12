//
//  WorkoutMetadata.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import Foundation
import SwiftUI

struct WorkoutMetadata: Identifiable, Decodable, Hashable {
    /// Stable identifier based on backend key to avoid random UUID churn.
    var id: String { workoutKey }
    let workoutKey: String
    let workoutActivityType: String
    let workoutStartDate: String
    let distance: String
    let duration: String
    let comment: String?
    let maxLayer: Int?
    let maxSubLayer: Int?
    let avg_humidity: String?
    let avg_temp: String?
    
    var date: Date {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return formatter.date(from: workoutStartDate) ?? Date()
    }
    
    var formattedDate: String {
        let date = self.date
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: date)
    }
    
    var formattedTime: String {
        let date = self.date
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
    
    var distanceInKm: String {
        guard let distanceValue = Double(distance) else { return "0 км" }
        return String(format: "%.2f км", distanceValue / 1000)
    }
    
    var durationInMinutes: String {
        guard let durationValue = Double(duration) else { return "0 мин" }
        return String(format: "%.0f мин", durationValue / 60)
    }
    
    var activityType: WorkoutActivityType? {
        return WorkoutActivityType(rawValue: workoutActivityType)
    }
    
    // MARK: - Equatable / Hashable manual to stay stable on key
    static func == (lhs: WorkoutMetadata, rhs: WorkoutMetadata) -> Bool {
        lhs.workoutKey == rhs.workoutKey
        && lhs.workoutActivityType == rhs.workoutActivityType
        && lhs.workoutStartDate == rhs.workoutStartDate
        && lhs.distance == rhs.distance
        && lhs.duration == rhs.duration
        && lhs.comment == rhs.comment
        && lhs.maxLayer == rhs.maxLayer
        && lhs.maxSubLayer == rhs.maxSubLayer
        && lhs.avg_humidity == rhs.avg_humidity
        && lhs.avg_temp == rhs.avg_temp
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(workoutKey)
        hasher.combine(workoutActivityType)
        hasher.combine(workoutStartDate)
        hasher.combine(distance)
        hasher.combine(duration)
        hasher.combine(comment)
        hasher.combine(maxLayer)
        hasher.combine(maxSubLayer)
        hasher.combine(avg_humidity)
        hasher.combine(avg_temp)
    }
}

struct DiagramDataPoint: Decodable {
    let time_numeric: Double
    let heartRate: Int
    let speed_kmh: Double
    let distanceMeters: Int
    let steps: Int
    let elevation: Double
    let latitude: Double
    let longitude: Double
    let temperatureCelsius: Double
}

struct DiagramDataResponse: Decodable {
    let data: [DiagramDataPoint]
    let states: [String]
}

enum WorkoutActivityType: String {
    case walkingRunning = "Walking/Running"
    case yoga = "Yoga"
    case water = "Water"
    case cycling = "Cycling"
    case strength = "Strength"
    
    var color: Color {
        switch self {
        case .walkingRunning: return .blue
        case .yoga: return .purple
        case .water: return .cyan
        case .cycling: return .green
        case .strength: return .orange
        }
    }
    
    var icon: String {
        switch self {
        case .walkingRunning: return "figure.walk"
        case .yoga: return "figure.mind.and.body"
        case .water: return "drop.fill"
        case .cycling: return "bicycle"
        case .strength: return "dumbbell.fill"
        }
    }
}
