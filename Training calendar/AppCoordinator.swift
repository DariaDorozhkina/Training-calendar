//
//  AppCoordinator.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI
import Combine

/// Основной координатор отвечает за построение навигационного стека.
final class AppCoordinator: ObservableObject {
    @Published var path: [AppRoute] = []
    @Published var presentedWorkout: WorkoutMetadata?
    
    func showWorkoutDetail(_ workout: WorkoutMetadata) {
        path.append(.workoutDetail(workout))
    }
    
    func presentWorkoutDetail(_ workout: WorkoutMetadata) {
        presentedWorkout = workout
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeAll()
    }
    
    @ViewBuilder
    func destination(for route: AppRoute) -> some View {
        switch route {
        case .workoutDetail(let workout):
            WorkoutDetailView(workout: workout)
        }
    }
}

/// Маршруты приложения.
enum AppRoute: Hashable {
    case workoutDetail(WorkoutMetadata)
}

struct AppCoordinatorView: View {
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            CalendarView()
                .navigationDestination(for: AppRoute.self) { route in
                    coordinator.destination(for: route)
                }
        }
        .sheet(item: $coordinator.presentedWorkout) { workout in
            WorkoutDetailView(workout: workout)
                .presentationDragIndicator(.visible)
        }
        .environmentObject(coordinator)
    }
}
