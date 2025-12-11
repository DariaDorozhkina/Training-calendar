//
//  CalendarView.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI

struct CalendarView: View {
    @StateObject private var viewModel = CalendarViewModel()
    @State private var showingWorkoutDetail = false
    @State private var selectedWorkout: WorkoutMetadata?
    
    var body: some View {
        NavigationStack {
                VStack(spacing: 0) {
                    headerView
                    weekdaysView
                    calendarGridView
                        .padding(.vertical, 8)
                    workoutListView
                    Spacer()
                }
            .navigationTitle("Календарь тренировок")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $selectedWorkout) { workout in
                WorkoutDetailView(workout: workout)
                    .presentationDetents([.fraction(0.9)])
                    .presentationDragIndicator(.visible)
            }
        }
    }
    
    private var headerView: some View {
        HStack {
            Button(action: viewModel.previousMonth) {
                Image(systemName: "chevron.left")
                    .font(.title2)
            }
            
            Spacer()
            
            Text(viewModel.monthYearString)
                .font(.title2.bold())
            
            Spacer()
            
            Button(action: viewModel.nextMonth) {
                Image(systemName: "chevron.right")
                    .font(.title2)
            }
        }
        .padding()
        .background(Color(.systemBackground))
    }
    
    private var weekdaysView: some View {
        HStack(spacing: 0) {
            ForEach(viewModel.weekdayHeaders, id: \.self) { weekday in
                Text(weekday)
                    .font(.caption)
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.horizontal)
    }
    
    private var calendarGridView: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
            // Пустые ячейки для выравнивания
            ForEach(0..<viewModel.firstWeekdayOffset, id: \.self) { _ in
                Color.clear
            }
            
            // Дни месяца
            ForEach(viewModel.daysInMonth, id: \.self) { date in
                DayCell(
                    date: date,
                    isToday: viewModel.isToday(date),
                    isSelected: viewModel.isSelected(date),
                    hasWorkout: viewModel.hasWorkout(date),
                    workoutColor: viewModel.getWorkoutColor(for: date)
                )
                .onTapGesture {
                    viewModel.selectDate(date)
                }
            }
        }
        .padding(.horizontal)
    }
    
    private var workoutListView: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Тренировки на \(formattedSelectedDate)")
                .font(.headline)
                .padding(.horizontal)
                .padding(.vertical, 12)
            
            if viewModel.workoutsForSelectedDate.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "figure.walk")
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    Text("Нет тренировок")
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, minHeight: 150)
            } else {
                List(viewModel.workoutsForSelectedDate) { workout in
                    WorkoutRow(
                            workout: workout,
                            color: viewModel.getWorkoutColor(for: workout.date) ?? .blue
                        ) {
                            selectedWorkout = workout
                        }
                }
                .listStyle(.plain)
            }
        }
        .background(Color(.systemBackground))
    }
    
    private var formattedSelectedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMMM"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: viewModel.selectedDate)
    }
}
