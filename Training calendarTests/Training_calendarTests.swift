//
//  Training_calendarTests.swift
//  Training calendarTests
//
//  Created by Daria Petrenko on 11.12.2025.
//


import XCTest
@testable import Training_calendar

final class Training_calendarTests: XCTestCase {
    func testDateFormattingInMetadataUsesRussianLocale() {
        let originalTimeZone = NSTimeZone.default
        NSTimeZone.default = TimeZone(secondsFromGMT: 0)!
        defer { NSTimeZone.default = originalTimeZone }
        
        let metadata = WorkoutMetadata(
            workoutKey: "formatCheck",
            workoutActivityType: "Yoga",
            workoutStartDate: "2025-12-11 10:30:00",
            distance: "1000",
            duration: "900",
            comment: nil,
            maxLayer: nil,
            maxSubLayer: nil,
            avg_humidity: nil,
            avg_temp: nil
        )
        
        let formatted = metadata.formattedDate.lowercased()
        let time = metadata.formattedTime
        
        XCTAssertTrue(formatted.contains("11 дек"), "Formatted date should be in Russian locale: \(formatted)")
        XCTAssertEqual(time, "10:30", "Formatted time should match source time")
    }
}

private final class EmptyAPIService: WorkoutAPIService {
    func fetchWorkouts() -> [Workout] { [] }
    func getWorkoutsForDate(_ date: Date) -> [WorkoutMetadata] { [] }
}
