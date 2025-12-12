//
//  CalendarViewModel.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import Foundation
import Combine
import SwiftUI

class CalendarViewModel: ObservableObject {
    @Published var currentDate: Date
    @Published var selectedDate: Date
    @Published var workoutsForSelectedDate: [WorkoutMetadata] = []
    @Published var daysWithWorkouts: Set<String> = []
    
    private var coordinator: AppCoordinator
    
    private let apiService: WorkoutAPIService
    
    init(apiService: WorkoutAPIService = MockAPIService.shared, currentDate: Date = Date(), coordinator: AppCoordinator) {
        self.apiService = apiService
        self.currentDate = currentDate
        self.selectedDate = currentDate
        self.coordinator = coordinator
        loadWorkouts()
        updateWorkoutsForSelectedDate()
    }
    
    func showWorkoutDetail(_ workout: WorkoutMetadata) {
        coordinator.showWorkoutDetail(workout)
    }
    
    private func loadWorkouts() {
        let workouts = apiService.fetchWorkouts()
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        for workout in workouts {
            if let dateString = workout.workoutStartDate.components(separatedBy: " ").first {
                daysWithWorkouts.insert(dateString)
            }
        }
    }
    
    func updateWorkoutsForSelectedDate() {
        workoutsForSelectedDate = apiService.getWorkoutsForDate(selectedDate)
    }
    
    func selectDate(_ date: Date) {
        selectedDate = date
        updateWorkoutsForSelectedDate()
    }
    
    func nextMonth() {
        currentDate = Calendar.current.date(byAdding: .month, value: 1, to: currentDate) ?? currentDate
    }
    
    func previousMonth() {
        currentDate = Calendar.current.date(byAdding: .month, value: -1, to: currentDate) ?? currentDate
    }
    
    func isToday(_ date: Date) -> Bool {
        Calendar.current.isDateInToday(date)
    }
    
    func isSelected(_ date: Date) -> Bool {
        Calendar.current.isDate(date, inSameDayAs: selectedDate)
    }
    
    func hasWorkout(_ date: Date) -> Bool {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateString = formatter.string(from: date)
        return daysWithWorkouts.contains(dateString)
    }
    
    func getWorkoutColor(for date: Date) -> Color {
        let workouts = apiService.getWorkoutsForDate(date)
        guard let firstWorkout = workouts.first else { return .blue }
        
        switch firstWorkout.workoutActivityType {
        case "Walking/Running": return .blue
        case "Yoga": return .purple
        case "Water": return .cyan
        case "Cycling": return .green
        case "Strength": return .orange
        default: return .blue
        }
    }
    
    var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: currentDate)
    }
    
    var daysInMonth: [Date] {
        let calendar = Calendar.current
        let range = calendar.range(of: .day, in: .month, for: currentDate)!
        let firstDayOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate))!
        
        return (0..<range.count).compactMap { dayOffset in
            calendar.date(byAdding: .day, value: dayOffset, to: firstDayOfMonth)
        }
    }
    
    var weekdayHeaders: [String] {
        let calendar = Calendar.current
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        return calendar.shortWeekdaySymbols.map { $0.prefix(2).uppercased() }
    }
    
    var firstWeekdayOffset: Int {
        let calendar = Calendar.current
        let firstDayOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate))!
        let weekday = calendar.component(.weekday, from: firstDayOfMonth)
        return (weekday - calendar.firstWeekday + 7) % 7
    }
}
