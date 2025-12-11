//
//  WorkoutDetailView.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import SwiftUI
import Charts
import MapKit

struct WorkoutDetailView: View {
    let workout: WorkoutMetadata
    @State private var diagramData: [DiagramDataPoint] = []
    @State private var mapRegion: MKCoordinateRegion
    @State private var mapAnnotations: [WorkoutLocation] = []
    @State private var mapPolyline: MKPolyline?
    @State private var showSpeedChart = false
    @State private var showHeartRateChart = false
    @Environment(\.dismiss) private var dismiss
    
    private let apiService = MockAPIService.shared
    
    init(workout: WorkoutMetadata) {
        self.workout = workout
        // Начальный регион карты
        _mapRegion = State(initialValue: MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 55.7558, longitude: 37.6173),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        ))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    headerSection
                    infoSection
                    
                    // Графики
                    chartsSection
                    
                    // Карта
                    mapSection
                    
                    // Комментарий
                    if let comment = workout.comment, !comment.isEmpty {
                        commentSection
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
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
                setupMap()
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
            
            if let maxLayer = workout.maxLayer, let maxSubLayer = workout.maxSubLayer {
                HStack {
                    infoCell(title: "Интенсивность", value: "\(maxLayer)/\(maxSubLayer)", icon: "chart.line.uptrend.xyaxis")
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var chartsSection: some View {
        VStack(spacing: 20) {
            if !diagramData.isEmpty {
                // Переключатели графиков
                HStack(spacing: 16) {
                    ChartToggleButton(
                        title: "Пульс",
                        icon: "heart.fill",
                        isActive: showHeartRateChart,
                        action: { showHeartRateChart.toggle() }
                    )
                    
                    ChartToggleButton(
                        title: "Скорость",
                        icon: "speedometer",
                        isActive: showSpeedChart,
                        action: { showSpeedChart.toggle() }
                    )
                }
                .padding(.horizontal)
                
                // График пульса
                if showHeartRateChart {
                    heartRateChart
                }
                
                // График скорости
                if showSpeedChart {
                    speedChart
                }
                
                // Если не выбран ни один график
                if !showHeartRateChart && !showSpeedChart {
                    VStack(spacing: 12) {
                        Image(systemName: "chart.line.uptrend.xyaxis")
                            .font(.system(size: 40))
                            .foregroundColor(.secondary)
                        Text("Выберите график для отображения")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(height: 150)
                }
            } else {
                // Нет данных для графиков
                VStack(spacing: 12) {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    Text("Нет данных для графиков")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(height: 150)
            }
        }
    }
    
    private var heartRateChart: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "heart.fill")
                    .foregroundColor(.red)
                Text("Пульс")
                    .font(.headline)
                Spacer()
                Text("bpm")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Chart(diagramData, id: \.time_numeric) { point in
                LineMark(
                    x: .value("Время", point.time_numeric),
                    y: .value("Пульс", point.heartRate)
                )
                .foregroundStyle(.red.gradient)
                .lineStyle(StrokeStyle(lineWidth: 3))
                
                AreaMark(
                    x: .value("Время", point.time_numeric),
                    y: .value("Пульс", point.heartRate)
                )
                .foregroundStyle(.red.opacity(0.1))
            }
            .frame(height: 200)
            .chartYAxis {
                AxisMarks(position: .leading)
            }
            .chartXAxis {
                AxisMarks(position: .bottom)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var speedChart: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "speedometer")
                    .foregroundColor(.blue)
                Text("Скорость")
                    .font(.headline)
                Spacer()
                Text("км/ч")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Chart(diagramData, id: \.time_numeric) { point in
                LineMark(
                    x: .value("Время", point.time_numeric),
                    y: .value("Скорость", point.speed_kmh)
                )
                .foregroundStyle(.blue.gradient)
                .lineStyle(StrokeStyle(lineWidth: 3))
                
                AreaMark(
                    x: .value("Время", point.time_numeric),
                    y: .value("Скорость", point.speed_kmh)
                )
                .foregroundStyle(.blue.opacity(0.1))
            }
            .frame(height: 200)
            .chartYAxis {
                AxisMarks(position: .leading)
            }
            .chartXAxis {
                AxisMarks(position: .bottom)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var mapSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "map.fill")
                    .foregroundColor(.green)
                Text("Маршрут тренировки")
                    .font(.headline)
                
                Spacer()
                
                if !mapAnnotations.isEmpty {
                    Text("\(mapAnnotations.count) точек")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            if !mapAnnotations.isEmpty {
                Map(coordinateRegion: $mapRegion,
                    annotationItems: mapAnnotations) { location in
                    MapAnnotation(coordinate: location.coordinate) {
                        Image(systemName: "mappin.circle.fill")
                            .foregroundColor(.red)
                            .font(.title2)
                            .overlay(
                                Image(systemName: workout.activityType?.icon ?? "figure.walk")
                                    .font(.caption)
                                    .foregroundColor(.white)
                                    .offset(y: 1)
                            )
                    }
                }
                .frame(height: 300)
                .cornerRadius(12)
                
                // Легенда карты
                HStack(spacing: 16) {
                    Label("Старт", systemImage: "flag.fill")
                        .font(.caption)
                        .foregroundColor(.green)
                    
                    Label("Финиш", systemImage: "flag.checkered")
                        .font(.caption)
                        .foregroundColor(.red)
                    
                    Label("Точки", systemImage: "mappin.circle.fill")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
                .padding(.horizontal)
            } else {
                // Нет данных для карты
                VStack(spacing: 12) {
                    Image(systemName: "map")
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    Text("Нет данных о маршруте")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(height: 150)
                .frame(maxWidth: .infinity)
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }
        }
    }
    
    private var commentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "text.bubble.fill")
                    .foregroundColor(.orange)
                Text("Комментарий")
                    .font(.headline)
            }
            
            Text(workout.comment ?? "")
                .font(.body)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(8)
        }
    }
    
    private func infoCell(title: String, value: String, icon: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            Text(value)
                .font(.headline)
                .minimumScaleFactor(0.8)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
    }
    
    private func loadDiagramData() {
        diagramData = apiService.fetchCompleteDiagramData(for: workout.workoutKey)
        if !diagramData.isEmpty {
            showHeartRateChart = true
        }
    }
    
    private func setupMap() {
        guard !diagramData.isEmpty else { return }
        
        // Фильтруем точки с координатами
        let validPoints = diagramData.filter { point in
            point.latitude != 0 && point.longitude != 0
        }
        
        guard !validPoints.isEmpty else { return }
        
        // Создаем аннотации
        var annotations: [WorkoutLocation] = []
        
        // Стартовая точка
        if let firstPoint = validPoints.first {
            annotations.append(WorkoutLocation(
                id: "start",
                coordinate: CLLocationCoordinate2D(
                    latitude: firstPoint.latitude,
                    longitude: firstPoint.longitude
                ),
                type: .start
            ))
        }
        
        // Финишная точка
        if let lastPoint = validPoints.last, validPoints.count > 1 {
            annotations.append(WorkoutLocation(
                id: "finish",
                coordinate: CLLocationCoordinate2D(
                    latitude: lastPoint.latitude,
                    longitude: lastPoint.longitude
                ),
                type: .finish
            ))
        }
        
        // Промежуточные точки (каждую 3-ю для наглядности)
        for (index, point) in validPoints.enumerated() {
            if index % 3 == 0 && index != 0 && index != validPoints.count - 1 {
                annotations.append(WorkoutLocation(
                    id: "point_\(index)",
                    coordinate: CLLocationCoordinate2D(
                        latitude: point.latitude,
                        longitude: point.longitude
                    ),
                    type: .waypoint
                ))
            }
        }
        
        self.mapAnnotations = annotations
        
        // Вычисляем регион для отображения всех точек
        updateMapRegion(for: validPoints)
    }
    
    private func updateMapRegion(for points: [DiagramDataPoint]) {
        guard !points.isEmpty else { return }
        
        var minLat = points[0].latitude
        var maxLat = points[0].latitude
        var minLon = points[0].longitude
        var maxLon = points[0].longitude
        
        for point in points {
            minLat = min(minLat, point.latitude)
            maxLat = max(maxLat, point.latitude)
            minLon = min(minLon, point.longitude)
            maxLon = max(maxLon, point.longitude)
        }
        
        let center = CLLocationCoordinate2D(
            latitude: (minLat + maxLat) / 2,
            longitude: (minLon + maxLon) / 2
        )
        
        let span = MKCoordinateSpan(
            latitudeDelta: (maxLat - minLat) * 1.5,
            longitudeDelta: (maxLon - minLon) * 1.5
        )
        
        // Минимальный спан для случаев, когда все точки близко
        let minSpan = 0.01
        self.mapRegion = MKCoordinateRegion(
            center: center,
            span: MKCoordinateSpan(
                latitudeDelta: max(span.latitudeDelta, minSpan),
                longitudeDelta: max(span.longitudeDelta, minSpan)
            )
        )
    }
}

// Note: Removed duplicate extension for WorkoutMetadata.activityType
