//
//  lab7_HetShahApp.swift
//  lab7_HetShah
//
//  Created by Het Shah on 2025-08-01.
//

import SwiftUI
import FirebaseCore

@main
struct lab7_HetShahApp: App {
    init() {
          FirebaseApp.configure()
      }

      let locationHelper = LocationHelper()

      var body: some Scene {
          WindowGroup {
              ContentView()
                  .environmentObject(locationHelper)
          }
      }
  }
