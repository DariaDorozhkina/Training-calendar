//
//  DayCell.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI

struct DayCell: View {
    let date: Date
    let isToday: Bool
    let isSelected: Bool
    let hasWorkout: Bool
    let workoutColor: Color?
    
    private var dayNumber: Int {
        Calendar.current.component(.day, from: date)
    }
    
    var body: some View {
        VStack(spacing: 4) {
            ZStack {
                Circle()
                    .fill(isSelected ? Color.blue : (isToday ? Color.blue.opacity(0.1) : Color.clear))
                    .frame(width: 36, height: 36)
                
                Text("\(dayNumber)")
                    .font(.system(size: 16, weight: isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? .white : (isToday ? .blue : .primary))
            }
            
            Circle()
                .fill(hasWorkout ? workoutColor ?? .blue : .clear)
                .frame(width: 6, height: 6)
        }
        .frame(height: 50)
    }
}
