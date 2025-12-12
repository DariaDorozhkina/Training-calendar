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
    
    func showWorkoutDetail(_ workout: WorkoutMetadata) {
        path.append(.workoutDetail(workout))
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
            WorkoutDetailView(workout: workout) {
                self.pop()
            }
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
            CalendarView(coordinator: coordinator)
                .navigationDestination(for: AppRoute.self) { route in
                    coordinator.destination(for: route)
                }
        }
    }
}
