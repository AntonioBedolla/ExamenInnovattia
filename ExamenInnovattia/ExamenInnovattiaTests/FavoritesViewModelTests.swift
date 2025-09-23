//
//  FavoritesViewModelTests.swift
//  ExamenInnovattiaTests
//
//  Created by Antonio Bedolla on 23/09/25.
//

import XCTest
@testable import ExamenInnovattia

final class FavoritesViewModelTests: XCTestCase {
    // Key que usa LocalStorageService (según lo compartido antes)
        private let favoritesKey = "favorites"

        override func setUpWithError() throws {
            // Aseguramos un estado limpio antes de cada test
            UserDefaults.standard.removeObject(forKey: favoritesKey)
        }

        override func tearDownWithError() throws {
            // Limpiamos después también
            UserDefaults.standard.removeObject(forKey: favoritesKey)
        }

        func testToggleFavoriteAddsAndRemoves() async {
            await MainActor.run {
                let vm = FavoritesViewModel()
                let product = Product(
                    id: 1,
                    title: "Test Product",
                    price: 9.99,
                    description: "Description",
                    category: "Category",
                    image: "https://example.com/image.png"
                )

                // Al inicio no debe ser favorito
                XCTAssertFalse(vm.isFavorite(product))
                XCTAssertEqual(vm.favorites.count, 0)

                // Agregar
                vm.toggleFavorite(product)
                XCTAssertTrue(vm.isFavorite(product), "El producto debería estar en favoritos después de toggle")
                XCTAssertEqual(vm.favorites.count, 1)

                // Quitar
                vm.toggleFavorite(product)
                XCTAssertFalse(vm.isFavorite(product), "El producto debería haberse quitado de favoritos")
                XCTAssertEqual(vm.favorites.count, 0)
            }
        }

        func testFavoritesPersistenceBetweenInstances() async {
            await MainActor.run {
                // agrega un favorito en una instancia
                let vm1 = FavoritesViewModel()
                let product = Product(
                    id: 2,
                    title: "Persistent Product",
                    price: 19.99,
                    description: "Desc",
                    category: "Cat",
                    image: "https://example.com/img.png"
                )
                vm1.toggleFavorite(product)
                XCTAssertTrue(vm1.isFavorite(product))

                // crea una nueva instancia del viewModel (debería leer de UserDefaults)
                let vm2 = FavoritesViewModel()
                XCTAssertTrue(vm2.isFavorite(product), "La segunda instancia debería cargar los favoritos persistidos")
                XCTAssertEqual(vm2.favorites.count, 1)
            }
        }
}
