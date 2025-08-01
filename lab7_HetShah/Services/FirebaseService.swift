//
//  FirebaseService.swift
//  lab7_HetShah
//
//  Created by Het Shah on 2025-08-01.
//

import Foundation
import FirebaseFirestore
import FirebaseFirestore

class FirebaseService {
    private let db = Firestore.firestore()
    private let collection = "places"

    func savePlace(_ place: Place, completion: @escaping (Error?) -> Void) {
        do {
            try db.collection(collection).document(place.id).setData(from: place)
            completion(nil)
        } catch {
            completion(error)
        }
    }

    func fetchPlaces(completion: @escaping ([Place]) -> Void) {
        db.collection(collection).order(by: "timestamp", descending: true).getDocuments { snapshot, error in
            if let snapshot = snapshot {
                let places = snapshot.documents.compactMap {
                    try? $0.data(as: Place.self)
                }
                completion(places)
            }
        }
    }
}
