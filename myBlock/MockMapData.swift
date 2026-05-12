//
//  MockMapData.swift
//  myBlock
//
//  Created by Peter Pineda on 5/11/26.
//


import Foundation
import CoreLocation

let mockMapMarkers = [
    MapMarkerItem(
        title: "Package theft reported",
        category: "Safety",
        coordinate: CLLocationCoordinate2D(latitude: 34.1161, longitude: -118.1503)
    ),
    MapMarkerItem(
        title: "Lost dog seen nearby",
        category: "Lost & Found",
        coordinate: CLLocationCoordinate2D(latitude: 34.1172, longitude: -118.1512)
    ),
    MapMarkerItem(
        title: "Tree trimming tomorrow",
        category: "Update",
        coordinate: CLLocationCoordinate2D(latitude: 34.1150, longitude: -118.1491)
    )
]
