//
//  WorkoutRow.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI

struct WorkoutRow: View {
    let workout: WorkoutMetadata
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Circle()
                    .fill(color)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: workout.activityType?.icon ?? "figure.walk")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(workout.workoutActivityType)
                        .font(.headline)
                    
                    Text(workout.formattedTime)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(workout.distanceInKm)
                        .font(.subheadline.bold())
                    Text(workout.durationInMinutes)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding(.vertical, 4)
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
