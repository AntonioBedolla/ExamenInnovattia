//
//  LocalStorageService.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

class LocalStorageService {
    private let favoritesKey = "favorites"
    
    func saveFavorites(_ products: [Product]) {
        if let data = try? JSONEncoder().encode(products) {
            UserDefaults.standard.set(data, forKey: favoritesKey)
        }
    }
    
    func loadFavorites() -> [Product] {
        guard let data = UserDefaults.standard.data(forKey: favoritesKey),
              let products = try? JSONDecoder().decode([Product].self, from: data) else {
            return []
        }
        return products
    }
}
