//
//  MapView.swift
//  lab7_HetShah
//
//  Created by Het Shah on 2025-08-01.
//
import SwiftUI
import MapKit

struct MapView: View {
    @EnvironmentObject var locationHelper: LocationHelper
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 43.6426, longitude: -79.3871),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @State private var places: [Place] = []

    let firebaseService = FirebaseService()

    var body: some View {
        VStack {
            if let userLocation = locationHelper.currentLocation {
                Map(coordinateRegion: $region, annotationItems: places) { place in
                    MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude)) {
                        VStack {
                            Image(systemName: "mappin.circle.fill")
                                .foregroundColor(.red)
                                .font(.title)
                            Text(place.name)
                                .font(.caption)
                                .padding(4)
                                .background(Color.white.opacity(0.8))
                                .cornerRadius(5)
                        }
                    }
                }
                .onAppear {
                    region.center = userLocation.coordinate
                    loadPlaces()
                }
                .edgesIgnoringSafeArea(.all)
            } else {
                Text("Fetching location...")
            }
        }
    }

    func loadPlaces() {
        firebaseService.fetchPlaces { fetchedPlaces in
            self.places = fetchedPlaces
        }
    }
}
