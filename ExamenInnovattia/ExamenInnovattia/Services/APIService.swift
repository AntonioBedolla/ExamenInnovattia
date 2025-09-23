//
//  APIService.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

class APIService: ProductServiceProtocol {
    static let shared = APIService()
    private let baseURL = "https://fakestoreapi.com"
    
    func fetchCategories() async throws -> [Category] {
        let url = URL(string: "\(baseURL)/products/categories")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let names = try JSONDecoder().decode([String].self, from: data)
        return names.map { Category(name: $0) }
    }
    
    func fetchProducts(category: String) async throws -> [Product] {
        let url = URL(string: "\(baseURL)/products/category/\(category)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([Product].self, from: data)
    }
    
    func fetchProductDetail(id: Int) async throws -> Product {
        let url = URL(string: "\(baseURL)/products/\(id)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(Product.self, from: data)
    }
}
