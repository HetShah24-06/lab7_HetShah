//
//
//  ContentView.swift
//  lab7_HetShah
//
//  Created by Het Shah on 2025-08-01.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            AddPlaceView()
                .tabItem {
                    Label("Add Place", systemImage: "plus")
                }

            MapView()
                .tabItem {
                    Label("Map", systemImage: "map")
                }
        }
    }
}

#Preview {
    ContentView()
}
