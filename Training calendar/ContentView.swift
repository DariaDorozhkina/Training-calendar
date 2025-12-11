//
//  ContentView.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var appCoordinator = AppCoordinator()
    
    var body: some View {
        NavigationStack(path: $appCoordinator.path) {
            CalendarView()
                .navigationDestination(for: WorkoutMetadata.self) { workout in
                    WorkoutDetailView(workout: workout)
                }
        }
        .environmentObject(appCoordinator)
    }
}

#Preview {
    ContentView()
}
