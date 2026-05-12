//
//  MapMarkerItem.swift
//  myBlock
//
//  Created by Peter Pineda on 5/11/26.
//


import Foundation
import CoreLocation

struct MapMarkerItem: Identifiable {
    let id = UUID()
    let title: String
    let category: String
    let coordinate: CLLocationCoordinate2D
}
