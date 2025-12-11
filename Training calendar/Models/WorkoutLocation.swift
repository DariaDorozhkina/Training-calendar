//
//  WorkoutLocation.swift
//  Training calendar
//
//  Created by Daria Petrenko on 11.12.2025.
//

import Foundation
import MapKit

struct WorkoutLocation: Identifiable {
    let id: String
    let coordinate: CLLocationCoordinate2D
    let type: LocationType
    
    enum LocationType {
        case start, finish, waypoint
    }
}
