//
//  AppCoordinator.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI
import Combine

class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    func push<Value>(_ value: Value) where Value: Hashable {
        path.append(value)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}

struct AppCoordinatorView: View {
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            CalendarView()
                .navigationDestination(for: String.self) { value in
                    // Здесь можно добавить другие экраны
                    EmptyView()
                }
        }
        .environmentObject(coordinator)
    }
}
