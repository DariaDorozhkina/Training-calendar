//
//  MockAPIService.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import Foundation

class MockAPIService {
    static let shared = MockAPIService()
    
    private init() {}
    
    func fetchWorkouts() -> [Workout] {
        let jsonData = """
        [
            {
                "workoutKey": "7823456789012345",
                "workoutActivityType": "Walking/Running",
                "workoutStartDate": "2025-11-25 09:30:00"
            },
            {
                "workoutKey": "7823456789012346",
                "workoutActivityType": "Yoga",
                "workoutStartDate": "2025-11-25 18:00:00"
            },
            {
                "workoutKey": "7823456789012347",
                "workoutActivityType": "Water",
                "workoutStartDate": "2025-11-24 07:15:00"
            },
            {
                "workoutKey": "7823456789012348",
                "workoutActivityType": "Walking/Running",
                "workoutStartDate": "2025-11-24 17:45:00"
            },
            {
                "workoutKey": "7823456789012349",
                "workoutActivityType": "Cycling",
                "workoutStartDate": "2025-11-23 10:00:00"
            },
            {
                "workoutKey": "7823456789012350",
                "workoutActivityType": "Walking/Running",
                "workoutStartDate": "2025-11-22 08:30:00"
            },
            {
                "workoutKey": "7823456789012351",
                "workoutActivityType": "Yoga",
                "workoutStartDate": "2025-11-22 19:00:00"
            },
            {
                "workoutKey": "7823456789012352",
                "workoutActivityType": "Water",
                "workoutStartDate": "2025-11-21 06:45:00"
            },
            {
                "workoutKey": "7823456789012353",
                "workoutActivityType": "Strength",
                "workoutStartDate": "2025-11-21 16:30:00"
            }
        ]
        """.data(using: .utf8)!
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode([Workout].self, from: jsonData)
        } catch {
            print("Error decoding workouts: \(error)")
            return []
        }
    }
    
    func fetchWorkoutMetadata(for workoutKey: String) -> WorkoutMetadata? {
        let metadata: [String: WorkoutMetadata] = [
            "7823456789012345": WorkoutMetadata(
                workoutKey: "7823456789012345",
                workoutActivityType: "Walking/Running",
                workoutStartDate: "2025-11-25 09:30:00",
                distance: "5230.50",
                duration: "2700.00",
                comment: "Утренняя пробежка в парке",
                maxLayer: 2,
                maxSubLayer: 4,
                avg_humidity: "65.00",
                avg_temp: "12.50"
            ),
            "7823456789012346": WorkoutMetadata(
                workoutKey: "7823456789012346",
                workoutActivityType: "Yoga",
                workoutStartDate: "2025-11-25 18:00:00",
                distance: "0.00",
                duration: "3600.00",
                comment: "Вечерняя йога для расслабления",
                maxLayer: 1,
                maxSubLayer: 8,
                avg_humidity: "45.00",
                avg_temp: "22.00"
            ),
            "7823456789012347": WorkoutMetadata(
                workoutKey: "7823456789012347",
                workoutActivityType: "Water",
                workoutStartDate: "2025-11-24 07:15:00",
                distance: "1500.00",
                duration: "2400.00",
                comment: "Моржевание в озере",
                maxLayer: 3,
                maxSubLayer: 6,
                avg_humidity: "80.00",
                avg_temp: "4.50"
            ),
            "7823456789012348": WorkoutMetadata(
                workoutKey: "7823456789012348",
                workoutActivityType: "Walking/Running",
                workoutStartDate: "2025-11-24 17:45:00",
                distance: "8120.00",
                duration: "4200.00",
                comment: "Вечерний бег по набережной",
                maxLayer: 3,
                maxSubLayer: 5,
                avg_humidity: "58.00",
                avg_temp: "8.00"
            ),
            "7823456789012349": WorkoutMetadata(
                workoutKey: "7823456789012349",
                workoutActivityType: "Cycling",
                workoutStartDate: "2025-11-23 10:00:00",
                distance: "25430.00",
                duration: "5400.00",
                comment: "Велопрогулка за городом",
                maxLayer: 2,
                maxSubLayer: 3,
                avg_humidity: "55.00",
                avg_temp: "14.00"
            ),
            "7823456789012350": WorkoutMetadata(
                workoutKey: "7823456789012350",
                workoutActivityType: "Walking/Running",
                workoutStartDate: "2025-11-22 08:30:00",
                distance: "10250.00",
                duration: "5040.00",
                comment: "Длинная пробежка",
                maxLayer: 3,
                maxSubLayer: 6,
                avg_humidity: "70.00",
                avg_temp: "6.00"
            ),
            "7823456789012351": WorkoutMetadata(
                workoutKey: "7823456789012351",
                workoutActivityType: "Yoga",
                workoutStartDate: "2025-11-22 19:00:00",
                distance: "0.00",
                duration: "2700.00",
                comment: "Хатха-йога",
                maxLayer: 1,
                maxSubLayer: 6,
                avg_humidity: "42.00",
                avg_temp: "21.00"
            ),
            "7823456789012352": WorkoutMetadata(
                workoutKey: "7823456789012352",
                workoutActivityType: "Water",
                workoutStartDate: "2025-11-21 06:45:00",
                distance: "800.00",
                duration: "1800.00",
                comment: "Утреннее закаливание",
                maxLayer: 2,
                maxSubLayer: 4,
                avg_humidity: "85.00",
                avg_temp: "3.00"
            ),
            "7823456789012353": WorkoutMetadata(
                workoutKey: "7823456789012353",
                workoutActivityType: "Strength",
                workoutStartDate: "2025-11-21 16:30:00",
                distance: "0.00",
                duration: "4500.00",
                comment: "Силовая тренировка в зале",
                maxLayer: 4,
                maxSubLayer: 8,
                avg_humidity: "40.00",
                avg_temp: "20.00"
            )
        ]
        
        return metadata[workoutKey]
    }
    
    func fetchDiagramData(for workoutKey: String) -> [DiagramDataPoint] {
        let diagramData: [String: [DiagramDataPoint]] = [
            "7823456789012345": [
                DiagramDataPoint(time_numeric: 0, heartRate: 72, speed_kmh: 0.0, distanceMeters: 0, steps: 0, elevation: 45.2, latitude: 55.7558, longitude: 37.6173, temperatureCelsius: 12.5),
                DiagramDataPoint(time_numeric: 1, heartRate: 85, speed_kmh: 6.2, distanceMeters: 103, steps: 120, elevation: 45.5, latitude: 55.7562, longitude: 37.6180, temperatureCelsius: 12.5),
                DiagramDataPoint(time_numeric: 2, heartRate: 92, speed_kmh: 7.8, distanceMeters: 233, steps: 265, elevation: 46.1, latitude: 55.7568, longitude: 37.6189, temperatureCelsius: 12.4)
            ],
            "7823456789012346": [
                DiagramDataPoint(time_numeric: 0, heartRate: 68, speed_kmh: 0.0, distanceMeters: 0, steps: 0, elevation: 45.0, latitude: 55.7558, longitude: 37.6173, temperatureCelsius: 22.0),
                DiagramDataPoint(time_numeric: 5, heartRate: 72, speed_kmh: 0.0, distanceMeters: 0, steps: 0, elevation: 45.0, latitude: 55.7558, longitude: 37.6173, temperatureCelsius: 22.0),
                DiagramDataPoint(time_numeric: 10, heartRate: 78, speed_kmh: 0.0, distanceMeters: 0, steps: 0, elevation: 45.0, latitude: 55.7558, longitude: 37.6173, temperatureCelsius: 22.0)
            ]
        ]
        
        return diagramData[workoutKey] ?? []
    }
    
    func getWorkoutsForDate(_ date: Date) -> [WorkoutMetadata] {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateString = formatter.string(from: date)
        
        return fetchWorkouts().compactMap { workout in
            let workoutDate = workout.workoutStartDate.components(separatedBy: " ").first ?? ""
            if workoutDate == dateString {
                return fetchWorkoutMetadata(for: workout.workoutKey)
            }
            return nil
        }
    }
}
