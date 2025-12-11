//
//  WorkoutDetailView.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI
import Charts

struct WorkoutDetailView: View {
    let workout: WorkoutMetadata
    @State private var diagramData: [DiagramDataPoint] = []
    @Environment(\.dismiss) private var dismiss
    
    private let apiService = MockAPIService.shared
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Основная информация
                    infoSection
                    
                    // График пульса
                    if !diagramData.isEmpty {
                        heartRateChart
                    }
                    
                    // Комментарий
                    if let comment = workout.comment, !comment.isEmpty {
                        commentSection
                    }
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Готово") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                loadDiagramData()
            }
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: 12) {
            Circle()
                .fill(Color(workout.activityType?.color ?? "blue"))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: workout.activityType?.icon ?? "figure.walk")
                        .foregroundColor(.white)
                        .font(.system(size: 28))
                )
            
            Text(workout.workoutActivityType)
                .font(.title.bold())
            
            Text(workout.formattedDate)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
    
    private var infoSection: some View {
        VStack(spacing: 16) {
            HStack {
                infoCell(title: "Дистанция", value: workout.distanceInKm, icon: "point.topleft.down.curvedto.point.bottomright.up")
                infoCell(title: "Длительность", value: workout.durationInMinutes, icon: "clock")
            }
            
            HStack {
                if let avgTemp = workout.avg_temp {
                    infoCell(title: "Температура", value: "\(avgTemp)°C", icon: "thermometer")
                }
                if let avgHumidity = workout.avg_humidity {
                    infoCell(title: "Влажность", value: "\(avgHumidity)%", icon: "humidity")
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private func infoCell(title: String, value: String, icon: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
    }
    
    private var heartRateChart: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Пульс во время тренировки")
                .font(.headline)
            
            Chart(diagramData, id: \.time_numeric) { point in
                LineMark(
                    x: .value("Время", point.time_numeric),
                    y: .value("Пульс", point.heartRate)
                )
                .foregroundStyle(.red)
                
                PointMark(
                    x: .value("Время", point.time_numeric),
                    y: .value("Пульс", point.heartRate)
                )
                .foregroundStyle(.red)
            }
            .frame(height: 200)
            .chartYAxis {
                AxisMarks(position: .leading)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var commentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Комментарий")
                .font(.headline)
            
            Text(workout.comment ?? "")
                .font(.body)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(8)
        }
    }
    
    private func loadDiagramData() {
        diagramData = apiService.fetchDiagramData(for: workout.workoutKey)
    }
}
