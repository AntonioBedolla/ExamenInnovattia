//
//  FavoritesViewModel.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

@MainActor
class FavoritesViewModel: ObservableObject {
    @Published private(set) var favorites: [Product] = []
    private let storage = LocalStorageService()
    
    init() {
        favorites = storage.loadFavorites()
    }
    
    func toggleFavorite(_ product: Product) {
        if favorites.contains(product) {
            favorites.removeAll { $0 == product }
        } else {
            favorites.append(product)
        }
        storage.saveFavorites(favorites)
    }
    
    func isFavorite(_ product: Product) -> Bool {
        favorites.contains(product)
    }
}
