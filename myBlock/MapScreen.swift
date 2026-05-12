import SwiftUI
import MapKit

struct MapScreen: View {

    @State private var cameraPosition: MapCameraPosition = .region(
    
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 34.1161,
                longitude: -118.1503
            ),
            span: MKCoordinateSpan(
                latitudeDelta: 0.01,
                longitudeDelta: 0.01
            )
        )
    )

    var body: some View {
        NavigationStack {
            Map(position: $cameraPosition) {
                ForEach(mockMapMarkers) { marker in
                    Annotation(marker.title, coordinate: marker.coordinate) {
                        VStack(spacing: 4) {
                            Image(systemName: markerIcon(for: marker.category))
                                .font(.title2)
                                .foregroundStyle(markerColor(for: marker.category))

                            Text(marker.title)
                                .font(.caption2)
                                .padding(6)
                                .background(.ultraThinMaterial)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
            }
            .navigationTitle("My Block")
        }
    }

    func markerColor(for category: String) -> Color {
        switch category {
        case "Safety":
            return .red
        case "Lost & Found":
            return .green
        case "Update":
            return .blue
        default:
            return .gray
        }
    }

    func markerIcon(for category: String) -> String {
        switch category {
        case "Safety":
            return "exclamationmark.triangle.fill"
        case "Lost & Found":
            return "pawprint.fill"
        case "Update":
            return "info.circle.fill"
        default:
            return "mappin.circle.fill"
        }
    }
}

#Preview {
    MapScreen()
}
