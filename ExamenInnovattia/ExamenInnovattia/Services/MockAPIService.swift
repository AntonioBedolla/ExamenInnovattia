//
//  MockAPIService.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

class MockAPIService: ProductServiceProtocol {
    func fetchCategories() async throws -> [Category] {
        return [
            Category(name: "electronics"),
            Category(name: "jewelery"),
            Category(name: "men's clothing"),
            Category(name: "women's clothing")
        ]
    }
    
    func fetchProducts(category: String) async throws -> [Product] {
        return [
            Product(id: 1,
                    title: "iPhone 14 Pro",
                    price: 999.99,
                    description: "Latest iPhone model",
                    category: "electronics",
                    image: "https://via.placeholder.com/150"),
            Product(id: 2,
                    title: "Gold Necklace",
                    price: 199.99,
                    description: "Elegant necklace",
                    category: "jewelery",
                    image: "https://via.placeholder.com/150")
        ]
    }
    
    func fetchProductDetail(id: Int) async throws -> Product {
        return Product(id: id,
                       title: "Mock Product",
                       price: 49.99,
                       description: "This is a mock product",
                       category: "mock",
                       image: "https://via.placeholder.com/150")
    }
}
