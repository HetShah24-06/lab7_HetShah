//
//  AddPlaceView.swift
//  lab7_HetShah
//
//  Created by Het Shah on 2025-08-01.
//
import SwiftUI
import CoreLocation
import MapKit

struct AddPlaceView: View {
    @State private var placeName: String = ""
    @State private var category: String = "Food"
    @State private var address: String = ""
    @State private var showAlert = false
    @State private var alertMessage = ""

    @State private var searchQuery: String = ""
    @State private var suggestions: [MKLocalSearchCompletion] = []

    @State private var searchCompleter = MKLocalSearchCompleter()
    @State private var completerDelegate: SearchCompleterDelegate? = nil

    let categories = ["Food", "Nature", "Tourist", "Custom"]

    let firebaseService = FirebaseService()
    let geocoder = CLGeocoder()

    var body: some View {
        VStack {
            Text("Add Favourite Place")
                .font(.title)
                .padding()

            Form {
                TextField("Place Name", text: $placeName)

                Picker("Category", selection: $category) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                    }
                }

                Section(header: Text("Search Address")) {
                    TextField("Start typing location...", text: $searchQuery)
                        .onChange(of: searchQuery) { newValue in
                            searchCompleter.queryFragment = newValue
                        }

                    if !suggestions.isEmpty {
                        List(suggestions, id: \.self) { suggestion in
                            VStack(alignment: .leading) {
                                Text(suggestion.title)
                                    .bold()
                                Text(suggestion.subtitle)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            .onTapGesture {
                                let fullAddress = suggestion.title + ", " + suggestion.subtitle
                                searchQuery = fullAddress
                                address = fullAddress
                                suggestions.removeAll()
                            }
                        }
                        .frame(height: 150)
                    }
                }
            }

            Button("Save Place") {
                savePlace()
            }
            .padding()
            .buttonStyle(.borderedProminent)
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Message"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }

            Spacer()
        }
        .onAppear {
            let delegate = SearchCompleterDelegate { results in
                self.suggestions = results
            }
            searchCompleter.resultTypes = .address
            searchCompleter.delegate = delegate
            self.completerDelegate = delegate 
        }
    }

    func savePlace() {
        geocoder.geocodeAddressString(address) { placemarks, error in
            if let error = error {
                alertMessage = "Geocoding failed: \(error.localizedDescription)"
                showAlert = true
                return
            }

            guard let location = placemarks?.first?.location else {
                alertMessage = "Location not found"
                showAlert = true
                return
            }

            let newPlace = Place(
                name: placeName,
                category: category,
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude,
                timestamp: Date()
            )

            firebaseService.savePlace(newPlace) { error in
                if let error = error {
                    alertMessage = "Failed to save: \(error.localizedDescription)"
                } else {
                    alertMessage = "Place saved successfully!"
                    placeName = ""
                    address = ""
                    searchQuery = ""
                }
                showAlert = true
            }
        }
    }
}

