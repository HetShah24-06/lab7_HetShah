//
//  Place.swift
//  lab7_HetShah
//
//  Created by Het Shah on 2025-08-01.
//

import Foundation
import CoreLocation

struct Place: Identifiable, Codable {
    var id: String = UUID().uuidString
    var name: String
    var category: String
    var latitude: Double
    var longitude: Double
    var timestamp: Date
}
