//
//  MockAPIService.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import Foundation

protocol WorkoutAPIService {
    func fetchWorkouts() -> [Workout]
    func getWorkoutsForDate(_ date: Date) -> [WorkoutMetadata]
}

class MockAPIService: WorkoutAPIService {
    static let shared = MockAPIService()
    
    private init() {}
    
    // MARK: - Public API
    
    func fetchWorkouts() -> [Workout] {
        guard let url = Bundle.main.url(forResource: "list_workouts", withExtension: "json") else {
            print("list_workouts.json not found in bundle")
            return []
        }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let envelope = try decoder.decode(ListWorkoutsEnvelope.self, from: data)
            return envelope.data
        } catch {
            print("Error decoding list_workouts.json: \(error)")
            return []
        }
    }
    
    func fetchWorkoutMetadata(for workoutKey: String) -> WorkoutMetadata? {
        guard let url = Bundle.main.url(forResource: "metadata", withExtension: "json") else {
            print("metadata.json not found in bundle")
            return nil
        }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let envelope = try decoder.decode(MetadataEnvelope.self, from: data)
            return envelope.workouts[workoutKey]
        } catch {
            print("Error decoding metadata.json: \(error)")
            return nil
        }
    }
    
    func fetchDiagramData(for workoutKey: String) -> [DiagramDataPoint] {
        return fetchCompleteDiagramData(for: workoutKey)
    }
    
    func getWorkoutsForDate(_ date: Date) -> [WorkoutMetadata] {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateString = formatter.string(from: date)
        
        let workouts = fetchWorkouts()
        return workouts.compactMap { workout in
            let workoutDate = workout.workoutStartDate.components(separatedBy: " ").first ?? ""
            if workoutDate == dateString {
                return fetchWorkoutMetadata(for: workout.workoutKey)
            }
            return nil
        }
    }
}

extension MockAPIService {
    func fetchCompleteDiagramData(for workoutKey: String) -> [DiagramDataPoint] {
        guard let url = Bundle.main.url(forResource: "diagram_data", withExtension: "json") else {
            print("diagram_data.json not found in bundle")
            return []
        }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let envelope = try decoder.decode(DiagramEnvelope.self, from: data)
            if let workout = envelope.workouts[workoutKey] {
                return workout.data
            } else {
                return []
            }
        } catch {
            print("Error decoding diagram_data.json: \(error)")
            return []
        }
    }
}

// MARK: - Private decoding envelopes

private struct ListWorkoutsEnvelope: Decodable {
    let description: String?
    let data: [Workout]
}

private struct MetadataEnvelope: Decodable {
    let description: String?
    let workouts: [String: WorkoutMetadata]
}

private struct DiagramEnvelope: Decodable {
    let description: String?
    let workouts: [String: DiagramWorkoutEntry]
}

private struct DiagramWorkoutEntry: Decodable {
    let description: String?
    let data: [DiagramDataPoint]
    let states: [String]?
}
